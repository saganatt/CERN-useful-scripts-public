import pickle
import pandas as pd

root_path = "/data2/mkabus/MLHEP/"
file_paths = ["mlout/df_train_1_2.pkl", "mlout/df_test_1_2.pkl"]

dir_names = {"refactor": "results-refactor-preprocess",
             "baseline": "results-myrun3-baseline"}

for file_path in file_paths:
    df_compare = {}
    for label, dirname in dir_names.items():
        with open(f"{root_path}/{dirname}/{file_path}", "rb") as filein:
            df_compare[label] = pickle.load(filein) 
    df_compare["baseline"].rename(columns={"signal": "class"}, inplace=True)

    for label, df in df_compare.items():
        df_compare[label].sort_values(by=["fY", "fCpa"], inplace=True)
        df_compare[label].reset_index(drop=True, inplace=True)
        df.sort_index(axis=1, inplace=True)

        #print(f"df {label} shape: {df.shape}")
        #print(df)

    df_diff = df_compare["baseline"].compare(df_compare["refactor"])
    print(f"diff:\n{df_diff}")
