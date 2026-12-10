import DkLaw.Basic

namespace DkLaw.D.B20260048205
open DkLaw

def law : Law :=
  ⟨"B20260048205", "/eli/lta/2026/482", "BEKH",
   "Bekendtgørelse om udbetaling af tilskud til oplæring i udlandet m.v. fra Arbejdsgivernes Uddannelsesbidrag", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 4, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 6, []⟩ (.node (.node .leaf "13" ⟨"active", 3, []⟩ .leaf) "14" ⟨"active", 5, []⟩ .leaf)) "15" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 3, []⟩ .leaf) "17" ⟨"active", 4, []⟩ .leaf) "18" ⟨"active", 4, []⟩ (.node (.node .leaf "19" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 4, []⟩ .leaf))) "20" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 4, []⟩ .leaf) "22" ⟨"active", 3, []⟩ .leaf) "23" ⟨"active", 5, []⟩ (.node (.node .leaf "24" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 3, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 4, []⟩ .leaf) "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 4, []⟩ (.node (.node .leaf "8" ⟨"active", 4, []⟩ .leaf) "9" ⟨"active", 4, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 0⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 5, stk. 4", "4", 2⟩, ⟨"§ 6, stk. 1", "4", 1⟩, ⟨"§ 6, stk. 1", "4", 2⟩, ⟨"§ 6, stk. 3", "4", 2⟩, ⟨"§ 7, stk. 2", "3", 2⟩, ⟨"§ 14, stk. 3", "8 b", 0⟩, ⟨"§ 17, stk. 2", "15", 2⟩, ⟨"§ 19, stk. 1", "12 a", 0⟩, ⟨"§ 22, stk. 3", "22", 1⟩, ⟨"§ 23, stk. 4", "20", 0⟩, ⟨"§ 24, stk. 3", "4", 0⟩, ⟨"§ 24, stk. 3", "4", 2⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 14, stk. 3", "§ 8 b", "missing_para"⟩, ⟨"§ 19, stk. 1", "§ 12 a", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260048205
