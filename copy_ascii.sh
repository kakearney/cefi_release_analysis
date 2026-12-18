#!/bin/bash

declare -A hcdir=(
  ["nep10khindcast-r20241015"]="/archive/e1n/fre/cefi/NEP/2024_08/NEP10k_082024_clean_spinup/gfdl.ncrc5-intel22-repro/"
  ["nep10khindcast-r20250818"]="/archive/e1n/fre/cefi/NEP/2025_03/NEP10k_COBALT_92-93_spinup_new_relax_ts/gfdl.ncrc6-intel23-repro/"
  ["nep10khindcast-r20250912"]="/archive/e1n/fre/cefi/NEP/2025_07/NEP10k_202507_physics_bgc/gfdl.ncrc6-intel23-repro/"
  ["nep10khindcast-r20260701"]="/arch0/e1n/fre/cefi/NEP/2026_04/NEP10k_202604_physics_bgc_uv_sponge/gfdl.ncrc6-intel25-repro/"
  ["nwa12hindcast-r20250715"]="/archive/acr/fre/NWA/2025_04/NWA12_COBALT_2025_04_bugfixes/gfdl.ncrc6-intel23-prod-hdf5/"
)


# ["nwa12hindcast-r20230520"]="/archive/acr/fre/NWA/2023_04/NWA12_COBALT_2023_04_kpo4-coastatten-physics/gfdl.ncrc5-intel22-prod/"

for key in "${!hcdir[@]}"; do
  for tarfile in "${hcdir[$key]}"ascii/*ascii_out.tar; do
    # Skip if no matching tar files exist in the directory
    [ -e "$tarfile" ] || continue

    # Strip the directory path so only the filename is used
    filename=$(basename "$tarfile")
    prefix="${filename/.ascii_out.tar/}"

    newfol="${key}/${prefix}"
    metadatafol="${prefix}.metadata.out"

    if [ ! -d "$newfol" ]; then
      mkdir -p "$newfol"
    fi

    # if [ ! -d "${newfol}/${metadatafol}" ]; then
      echo "** Extracting from ${tarfile} **"
      tar xvf $tarfile -C $newfol #./$metadatafol
    # fi

  done
done


