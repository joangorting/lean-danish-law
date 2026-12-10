import DkLaw.Basic

namespace DkLaw.D.B20180076205
open DkLaw

def law : Law :=
  ⟨"B20180076205", "/eli/lta/2018/762", "BEKH",
   "Bekendtgørelse om særlige uddannelses- og kvalifikationskrav til besætningen på skibe der sejler i polare områder", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 3, []⟩ (.node .leaf "16" ⟨"active", 1, []⟩ .leaf))) "17" ⟨"active", 4, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 4, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3", "2", 0⟩, ⟨"§ 4", "2", 0⟩, ⟨"§ 4", "3", 0⟩, ⟨"§ 4", "12", 0⟩, ⟨"§ 5, stk. 1", "3", 0⟩, ⟨"§ 5, stk. 1", "4", 0⟩, ⟨"§ 5, stk. 2", "3", 0⟩, ⟨"§ 5, stk. 2", "4", 0⟩, ⟨"§ 5, stk. 4", "5", 1⟩, ⟨"§ 6", "3", 0⟩, ⟨"§ 6", "4", 0⟩, ⟨"§ 15, stk. 1", "3", 0⟩, ⟨"§ 15, stk. 1", "4", 0⟩, ⟨"§ 15, stk. 1", "5", 1⟩, ⟨"§ 15, stk. 3", "15", 2⟩, ⟨"§ 17, stk. 1", "3", 0⟩, ⟨"§ 17, stk. 2", "4", 0⟩, ⟨"§ 17, stk. 4", "17", 1⟩, ⟨"§ 17, stk. 4", "17", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20180076205
