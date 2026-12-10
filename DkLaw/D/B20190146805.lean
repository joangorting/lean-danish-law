import DkLaw.Basic

namespace DkLaw.D.B20190146805
open DkLaw

def law : Law :=
  ⟨"B20190146805", "/eli/lta/2019/1468", "BEKH",
   "Bekendtgørelse om arbejdsgiveres anmodning om refusion og tilbagebetaling af refusion i forbindelse med medarbejderes deltagelse i et jobafklaringsforløb m.v.", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20190146805
