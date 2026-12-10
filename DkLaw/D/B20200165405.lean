import DkLaw.Basic

namespace DkLaw.D.B20200165405
open DkLaw

def law : Law :=
  ⟨"B20200165405", "/eli/lta/2020/1654", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om begrænsninger for kollektiv trafik i Hjørring, Frederikshavn, Brønderslev, Jammerbugt, Vesthimmerland, Thisted og Læsø kommuner", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20200165405
