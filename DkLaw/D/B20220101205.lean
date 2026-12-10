import DkLaw.Basic

namespace DkLaw.D.B20220101205
open DkLaw

def law : Law :=
  ⟨"B20220101205", "/eli/lta/2022/1012", "BEKH",
   "Bekendtgørelse om pulje til grøn efteruddannelse og opkvalificering inden for arbejdsmarkedsuddannelserne og erhvervsuddannelserne", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 1, []⟩ (.node .leaf "16" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 4, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "20", 0⟩, ⟨"§ 3", "2", 1⟩, ⟨"§ 4, stk. 1", "2", 1⟩, ⟨"§ 4, stk. 2", "2", 1⟩, ⟨"§ 7, stk. 1", "6", 0⟩, ⟨"§ 7, stk. 2", "4", 0⟩, ⟨"§ 7, stk. 2", "6", 0⟩, ⟨"§ 9, stk. 1", "8", 0⟩, ⟨"§ 9, stk. 2", "4", 0⟩, ⟨"§ 9, stk. 2", "5", 0⟩, ⟨"§ 9, stk. 2", "8", 0⟩, ⟨"§ 10", "2", 0⟩, ⟨"§ 11, stk. 2", "2", 1⟩, ⟨"§ 11, stk. 3", "2", 0⟩, ⟨"§ 12", "14", 0⟩, ⟨"§ 12", "15", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1, stk. 1", "§ 20", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220101205
