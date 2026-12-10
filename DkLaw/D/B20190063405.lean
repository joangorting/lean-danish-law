import DkLaw.Basic

namespace DkLaw.D.B20190063405
open DkLaw

def law : Law :=
  ⟨"B20190063405", "/eli/lta/2019/634", "BEKH",
   "Bekendtgørelse om gennemførelse af visse bestemmelser i den reviderede Eurodac-forordning vedrørende retshåndhævende myndigheders adgang til at foretage søgninger i Eurodac-systemet", "",
   (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20190063405
