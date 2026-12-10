import DkLaw.Basic

namespace DkLaw.D.B20070070905
open DkLaw

def law : Law :=
  ⟨"B20070070905", "/eli/lta/2007/709", "BEKH",
   "Bekendtgørelse om fremgangsmåden ved kontant udbetaling mv. af efterlønsbidrag og fleksydelsesbidrag", "",
   (.node (.node .leaf "1" ⟨"active", 6, []⟩ .leaf) "2" ⟨"active", 6, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20070070905
