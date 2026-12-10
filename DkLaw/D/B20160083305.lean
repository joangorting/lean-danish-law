import DkLaw.Basic

namespace DkLaw.D.B20160083305
open DkLaw

def law : Law :=
  ⟨"B20160083305", "/eli/lta/2016/833", "BEKH",
   "Bekendtgørelse om fastsættelse af miljømål for vandløb, søer, kystvande, overgangsvande og grundvand", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 5, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "15" ⟨"active", 2, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 9, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 3, []⟩ (.node (.node .leaf "7" ⟨"active", 4, []⟩ .leaf) "8" ⟨"active", 4, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "11", 0⟩, ⟨"§ 3, stk. 3", "7", 0⟩, ⟨"§ 3, stk. 7", "3", 3⟩, ⟨"§ 3, stk. 7", "3", 6⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 8, stk. 4", "2", 1⟩, ⟨"§ 12", "11", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20160083305
