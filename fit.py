import sys
import argparse
import numpy as np
import pandas as pd
from scipy.optimize import curve_fit
import matplotlib.pyplot as plt

BENCH_EVENTS_PER_DF_K = [10000.0, 20000.0, 30000.0, 50000.0, 103000.0]
BENCH_RATE_K = [10000, 5500, 4000, 3000, 870]
BENCH_EVENTS_PER_DF = [10.0, 20.0, 30.0, 50.0, 103.0]
BENCH_RATE = [10, 5.5, 4, 3, 0.870]

class FN2:
  name = "N^2"
  label = "{0:.3f}x^2 + {1:.3f}x + {2:.3f}"

  def eval(x, a, b, c):
    return a*x*x + b*x + c

class FNLOGN:
  name = "N log N"
  label = "{0:.3f}x log(x) + {1:.3f}"

  def eval(x, a, b):
    return a*x*np.log(x) + b

class FLOGN:
  name = "log N"
  label = "{0:.3f}log(x) + {1:.3f}"

  def eval(x, a, b):
    return a*np.log(x) + b


def fit_fun(x, y, fun, interp_x):
  print(f"********************** {fun.name} ***************************")
  params, _, infodict, mesg, ier = curve_fit(fun.eval, x, y, full_output=True)
  print(f"mesg: {mesg} ier: {ier}")
  res_err = infodict["fvec"]
  print(f"residuals: {res_err}")
  mean_err = np.mean(np.abs(res_err))
  stddev_err = np.std(np.abs(res_err))
  print(f"mean error: {mean_err:.3f} +/- {stddev_err:.3f}")
  y_fit = fun.eval(interp_x, *params)
  print(f"Params: {params}")
  plt.plot(interp_x, y_fit, '-', label=fun.label.format(*params))

def plot_interp(x_points, y_points, interp_xx=None, interp_y=None, std_dev=None):
  fig = plt.figure(figsize=(10, 8))
  plt.errorbar(x_points, y_points, yerr=std_dev, fmt=".", label="input points")
  if not interp_xx is None and not interp_y is None:
    plt.plot(interp_xx, interp_y, '-x', label="interpolation")
  return fig

def fit_jf_results():
  interp_x = np.linspace(2, 120, 60)
  interp_rate = np.interp(interp_x, BENCH_EVENTS_PER_DF, BENCH_RATE)
  fig_rate = plot_interp(BENCH_EVENTS_PER_DF, BENCH_RATE, interp_x, interp_rate)
  plt.xlabel("Events / DF")
  plt.ylabel("Processing rate (events / s)")
  fig_rate.savefig("interpolated_bench_rate.png", bbox_inches='tight')

  BENCH_TIME = [events / rate for rate, events in zip(BENCH_RATE, BENCH_EVENTS_PER_DF)]
  print(BENCH_TIME)
  interp_time = np.interp(interp_x, BENCH_EVENTS_PER_DF, BENCH_TIME)
  fig_time = plot_interp(BENCH_EVENTS_PER_DF, BENCH_TIME, interp_x, interp_time)

  fit_fun(BENCH_EVENTS_PER_DF, BENCH_TIME, FN2, interp_x)
  fit_fun(BENCH_EVENTS_PER_DF, BENCH_TIME, FNLOGN, interp_x)
  fit_fun(BENCH_EVENTS_PER_DF, BENCH_TIME, FLOGN, interp_x)

  plt.xlabel("Events / DF")
  plt.ylabel("Time to process")
  plt.legend(loc="best", frameon=False, fontsize=15)
  fig_time.savefig("interpolated_bench_time.png", bbox_inches='tight')

def fit_benchmark_results(bench_file, out_file):
  df = pd.read_csv(bench_file)

  df_means = df[df["name"].str.endswith("_mean")].copy()
  df_stddevs = df[df["name"].str.endswith("_stddev")].copy()

  if df_means.empty:
    df_fin = df
    df_fin["mean_time"] = df["real_time"]
    df_fin["stddev_time"] = pd.Series(0, index=df.index)
  else: # csv with aggregated benchmark results
    df_fin = df_means
    df_fin["mean_time"] = df_means["real_time"]
    df_fin["stddev_time"] = df_stddevs["real_time"]

  df_fin["name"] = df_fin["name"].str.removesuffix("_mean")
  df_fin[["name", "input_size"]] = df_fin["name"].str.split("/", expand=True)
  df_fin["input_size"] = df_fin["input_size"].astype("float64")
  print(df_fin.columns)

  df_fin = df_fin.groupby("name").agg(lambda x: x.tolist()).sort_values(by="name")
  print(df_fin)

  print(df_fin["input_size"])
  print(len(df_fin["input_size"]))

  interp_x = np.logspace(base=2, start=21, stop=31, num=11)
  for name, sizes, means, stddevs in zip(df_fin.index.values, df_fin["input_size"], df_fin["mean_time"], df_fin["stddev_time"]):
      fig_time = plot_interp(sizes, means, std_dev=stddevs)
      fit_fun(sizes, means, FN2, interp_x)
      fit_fun(sizes, means, FNLOGN, interp_x)
      fit_fun(sizes, means, FLOGN, interp_x)

      plt.xlabel("Input size")
      plt.ylabel("Real time (ns)")
      plt.legend(loc="best", frameon=False, fontsize=15)
      plt.title(name)
      fig_time.savefig(f"{out_file}_{name}.png", bbox_inches='tight')

def main(argv):
  parser = argparse.ArgumentParser()
  parser.add_argument("--bench_file", dest="bench_file",
                      help="csv file with benchmark results")
  parser.add_argument("--out_file", dest="out_file",
                      help="Output file name pattern")
  args = parser.parse_args()

  if args.bench_file is not None:
    fit_benchmark_results(args.bench_file, args.out_file)
  else:
    fit_jf_results()

if __name__ == '__main__':
    main(sys.argv)
