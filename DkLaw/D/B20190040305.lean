import DkLaw.Basic

namespace DkLaw.D.B20190040305
open DkLaw

def law : Law :=
  ⟨"B20190040305", "/eli/lta/2019/403", "BEKH",
   "Bekendtgørelse for Færøerne om vederlag for Patent- og Varemærkestyrelsens opgaveløsning, særlige ekspeditioner, udskrifter m.v.", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 4, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ (.node .leaf "7" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20190040305
