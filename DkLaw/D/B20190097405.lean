import DkLaw.Basic

namespace DkLaw.D.B20190097405
open DkLaw

def law : Law :=
  ⟨"B20190097405", "/eli/lta/2019/974", "BEKH",
   "Bekendtgørelse om opgørelse og afregning af kommunal udligning og tilskud til kommunerne for 2020", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 3, []⟩ (.node .leaf "17" ⟨"active", 2, []⟩ .leaf))) "18" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 4, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4", "5", 1⟩, ⟨"§ 5, stk. 1", "9 a", 4⟩, ⟨"§ 5, stk. 1", "9 c", 2⟩, ⟨"§ 5, stk. 1", "9 c", 4⟩, ⟨"§ 5, stk. 1", "9 c", 5⟩, ⟨"§ 5, stk. 1", "9 c", 6⟩, ⟨"§ 7, stk. 1", "5", 0⟩, ⟨"§ 7, stk. 1", "5", 1⟩, ⟨"§ 7, stk. 3", "7", 1⟩, ⟨"§ 8", "5", 1⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 14", "5", 0⟩, ⟨"§ 14", "7", 0⟩, ⟨"§ 14", "9", 0⟩, ⟨"§ 16, stk. 1", "13", 0⟩, ⟨"§ 17, stk. 1", "8", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 5, stk. 1", "§ 9 a", "missing_para"⟩, ⟨"§ 5, stk. 1", "§ 9 c", "missing_para"⟩, ⟨"§ 5, stk. 1", "§ 9 c", "missing_para"⟩, ⟨"§ 5, stk. 1", "§ 9 c", "missing_para"⟩, ⟨"§ 5, stk. 1", "§ 9 c", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20190097405
