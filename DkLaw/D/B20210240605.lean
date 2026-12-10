import DkLaw.Basic

namespace DkLaw.D.B20210240605
open DkLaw

def law : Law :=
  ⟨"B20210240605", "/eli/lta/2021/2406", "BEKH",
   "Bekendtgørelse for Færøerne om vederlag til stævningsmænd og til vidner i fogedforretninger", "",
   (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20210240605
