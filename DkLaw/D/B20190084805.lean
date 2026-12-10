import DkLaw.Basic

namespace DkLaw.D.B20190084805
open DkLaw

def law : Law :=
  ⟨"B20190084805", "/eli/lta/2019/848", "BEKH",
   "Bekendtgørelse om forpligtelser for speciallæger i øre-næse-halssygdomme i forbindelse med henvisning til høreapparatbehandling", "",
   (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20190084805
