import DkLaw.Basic

namespace DkLaw.D.B20120075005
open DkLaw

def law : Law :=
  ⟨"B20120075005", "/eli/lta/2012/750", "BEKH",
   "Bekendtgørelse om standardvedtægt for institutioner for almengymnasiale uddannelser og almen voksenuddannelse", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 3, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "2", 0⟩, ⟨"§ 1, stk. 1", "3", 0⟩, ⟨"§ 4", "5", 0⟩, ⟨"§ 5, stk. 1", "6", 2⟩, ⟨"§ 5, stk. 1", "6", 0⟩, ⟨"§ 5, stk. 2", "12", 2⟩, ⟨"§ 5, stk. 2", "12", 3⟩, ⟨"§ 5, stk. 2", "16", 0⟩, ⟨"§ 5, stk. 3", "20", 0⟩, ⟨"§ 7", "9", 1⟩, ⟨"§ 7", "2", 0⟩, ⟨"§ 7", "3", 0⟩, ⟨"§ 8", "2", 0⟩, ⟨"§ 10", "4", 1⟩, ⟨"§ 10", "4", 2⟩, ⟨"§ 11, stk. 1", "9", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 5, stk. 2", "§ 16", "missing_para"⟩, ⟨"§ 5, stk. 3", "§ 20", "missing_para"⟩, ⟨"§ 10", "§ 4, stk. 2", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20120075005
