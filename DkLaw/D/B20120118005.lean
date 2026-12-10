import DkLaw.Basic

namespace DkLaw.D.B20120118005
open DkLaw

def law : Law :=
  ⟨"B20120118005", "/eli/lta/2012/1180", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om verifikation og rapportering af CO2-udledning og tonkilometerdata m.v.", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20120118005
