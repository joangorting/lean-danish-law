import DkLaw.Basic

namespace DkLaw.D.B20150129605
open DkLaw

def law : Law :=
  ⟨"B20150129605", "/eli/lta/2015/1296", "BEKH",
   "Bekendtgørelse om normalhandelsværdier for heste og kreaturer mv.", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20150129605
