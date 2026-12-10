import DkLaw.Basic

namespace DkLaw.D.B20150171905
open DkLaw

def law : Law :=
  ⟨"B20150171905", "/eli/lta/2015/1719", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om nedsættelse af faglige rådgivende udvalg under Forebyggelsesfonden", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20150171905
