import DkLaw.Basic

namespace DkLaw.D.B19910015705
open DkLaw

def law : Law :=
  ⟨"B19910015705", "/eli/lta/1991/157", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelser af koncessioner for Fyns kommunale Telefonselskab, Tele Sønderjylland A/S og Det Store Nordiske Telegraf-Selskab A/S", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19910015705
