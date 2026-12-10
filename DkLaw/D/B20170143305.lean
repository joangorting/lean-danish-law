import DkLaw.Basic

namespace DkLaw.D.B20170143305
open DkLaw

def law : Law :=
  ⟨"B20170143305", "/eli/lta/2017/1433", "BEKH",
   "Bekendtgørelse om krav til udledning af visse forurenende stoffer til vandløb, søer, overgangsvande, kystvande og havområder", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 3, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 3, []⟩ (.node .leaf "2" ⟨"active", 1, []⟩ .leaf))) "3" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 4, []⟩ .leaf) "5" ⟨"active", 2, []⟩ (.node .leaf "6" ⟨"active", 7, []⟩ .leaf)) "7" ⟨"active", 4, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3", "4", 3⟩, ⟨"§ 4, stk. 1", "4", 3⟩, ⟨"§ 6, stk. 1", "7", 1⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 6, stk. 4", "4", 3⟩, ⟨"§ 7, stk. 1", "6", 0⟩, ⟨"§ 7, stk. 2", "8", 0⟩, ⟨"§ 7, stk. 4", "4", 3⟩, ⟨"§ 8, stk. 1", "6", 1⟩, ⟨"§ 9", "4", 3⟩, ⟨"§ 9", "7", 4⟩, ⟨"§ 9", "4", 4⟩, ⟨"§ 12, stk. 3", "8", 3⟩, ⟨"§ 13", "4", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20170143305
