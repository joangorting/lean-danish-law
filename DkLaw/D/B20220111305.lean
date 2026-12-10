import DkLaw.Basic

namespace DkLaw.D.B20220111305
open DkLaw

def law : Law :=
  ⟨"B20220111305", "/eli/lta/2022/1113", "BEKH",
   "Bekendtgørelse om udelukkelse fra fællesskab, herunder anbringelse i observationscelle m.v. i anstalter", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "15" ⟨"active", 2, []⟩ .leaf))) "2" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 6, []⟩ .leaf) "4" ⟨"active", 3, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "223", 0⟩, ⟨"§ 1, stk. 2", "2", 0⟩, ⟨"§ 1, stk. 2", "3", 0⟩, ⟨"§ 1, stk. 2", "7", 0⟩, ⟨"§ 1, stk. 2", "8", 0⟩, ⟨"§ 3, stk. 4", "3", 3⟩, ⟨"§ 4, stk. 1", "5", 0⟩, ⟨"§ 5", "4", 0⟩, ⟨"§ 6, stk. 1", "4", 0⟩, ⟨"§ 6, stk. 1", "5", 0⟩, ⟨"§ 14, stk. 2", "14", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1, stk. 2", "§ 223", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220111305
