import DkLaw.Basic

namespace DkLaw.D.B20190068505
open DkLaw

def law : Law :=
  ⟨"B20190068505", "/eli/lta/2019/685", "BEKH",
   "Bekendtgørelse om skattetvistbilæggelse", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20190068505
