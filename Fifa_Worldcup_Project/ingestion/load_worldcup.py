import subprocess
import os
import glob
import boto3

# ===== CONFIG =====
BUCKET_NAME = "naveedjokhio-datalake"
S3_PREFIX = "raw/worldcup2026/"
KAGGLE_DATASET = "mominullptr/fifa-world-cup-2026-dataset"
DOWNLOAD_DIR = "worldcup_raw"

s3 = boto3.client("s3")


def download_from_kaggle(dataset, download_dir):
    print(f"Downloading dataset '{dataset}' from Kaggle...")
    os.makedirs(download_dir, exist_ok=True)
    subprocess.run(
        [
            "kaggle", "datasets", "download",
            "-d", dataset,
            "-p", download_dir,
            "--unzip"
        ],
        check=True
    )
    print("Download complete.")


def upload_all_csvs_to_s3(download_dir, bucket, prefix):
    csv_files = glob.glob(os.path.join(download_dir, "*.csv"))
    if not csv_files:
        print("No CSV files found to upload.")
        return

    for file_path in csv_files:
        filename = os.path.basename(file_path)
        s3_key = prefix + filename
        print(f"Uploading {filename} -> s3://{bucket}/{s3_key} ...")
        s3.upload_file(file_path, bucket, s3_key)
        print(f"Uploaded: {filename}")


if __name__ == "__main__":
    download_from_kaggle(KAGGLE_DATASET, DOWNLOAD_DIR)
    upload_all_csvs_to_s3(DOWNLOAD_DIR, BUCKET_NAME, S3_PREFIX)
    print("\nDone! All World Cup 2026 CSV files uploaded to S3 -> raw/worldcup2026/")
