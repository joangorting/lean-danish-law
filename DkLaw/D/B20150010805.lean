import DkLaw.Basic

namespace DkLaw.D.B20150010805
open DkLaw

def law : Law :=
  ⟨"B20150010805", "/eli/lta/2015/108", "BEKH",
   "Bekendtgørelse om afdragsordninger, fristfastsættelse for spildevandshåndtering og tilslutningsbidragets forfaldstidspunkt", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node .leaf "4" ⟨"active", 4, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 9, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "5", 1⟩, ⟨"§ 3, stk. 2", "28", 4⟩, ⟨"§ 3, stk. 2", "30", 1⟩, ⟨"§ 4, stk. 1", "3", 0⟩, ⟨"§ 4, stk. 4", "9", 2⟩, ⟨"§ 5, stk. 1", "3", 0⟩, ⟨"§ 5, stk. 1", "4", 2⟩, ⟨"§ 6, stk. 1", "7", 0⟩, ⟨"§ 6, stk. 1", "8", 0⟩, ⟨"§ 6, stk. 3", "28", 4⟩, ⟨"§ 6, stk. 3", "30", 1⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 7, stk. 1", "8", 4⟩, ⟨"§ 8, stk. 4", "8", 3⟩, ⟨"§ 8, stk. 5", "8", 4⟩, ⟨"§ 9, stk. 2", "3", 0⟩, ⟨"§ 9, stk. 2", "6", 0⟩, ⟨"§ 9, stk. 2", "8", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 3, stk. 2", "§ 28", "missing_para"⟩, ⟨"§ 3, stk. 2", "§ 30", "missing_para"⟩, ⟨"§ 6, stk. 3", "§ 28", "missing_para"⟩, ⟨"§ 6, stk. 3", "§ 30", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20150010805
