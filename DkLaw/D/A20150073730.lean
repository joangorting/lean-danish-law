import DkLaw.Basic

namespace DkLaw.D.A20150073730
open DkLaw

def law : Law :=
  ⟨"A20150073730", "/eli/lta/2015/737", "LOVH",
   "Lov om anlæg af en ny Storstrømsbro og nedrivning af den eksisterende Storstrømsbro", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 6, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 5, []⟩ .leaf) "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 2, []⟩ (.node .leaf "18" ⟨"active", 2, []⟩ .leaf))) "19" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 5, []⟩ (.node .leaf "4" ⟨"active", 6, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 6, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 2", "1", 0⟩, ⟨"§ 2", "3", 0⟩, ⟨"§ 2", "4", 0⟩, ⟨"§ 3, stk. 1", "18", 0⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 3, stk. 4", "3", 1⟩, ⟨"§ 3, stk. 4", "3", 2⟩, ⟨"§ 3, stk. 5", "3", 2⟩, ⟨"§ 3, stk. 5", "3", 1⟩, ⟨"§ 4, stk. 1", "4", 2⟩, ⟨"§ 4, stk. 2", "3", 2⟩, ⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 4, stk. 4", "4", 1⟩, ⟨"§ 4, stk. 4", "4", 2⟩, ⟨"§ 4, stk. 5", "4", 1⟩, ⟨"§ 4, stk. 5", "4", 2⟩, ⟨"§ 4, stk. 6", "3", 2⟩, ⟨"§ 4, stk. 6", "4", 2⟩, ⟨"§ 4, stk. 6", "4", 1⟩, ⟨"§ 7, stk. 1", "1", 0⟩, ⟨"§ 7, stk. 1", "50", 0⟩, ⟨"§ 7, stk. 1", "65", 1⟩, ⟨"§ 7, stk. 1", "65", 2⟩, ⟨"§ 7, stk. 1", "65", 3⟩, ⟨"§ 7, stk. 2", "1", 0⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 9, stk. 1", "1", 0⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 9, stk. 3", "9", 1⟩, ⟨"§ 9, stk. 4", "9", 2⟩, ⟨"§ 9, stk. 4", "9", 3⟩, ⟨"§ 9, stk. 5", "9", 1⟩, ⟨"§ 9, stk. 6", "9", 2⟩, ⟨"§ 9, stk. 6", "9", 3⟩, ⟨"§ 9, stk. 6", "9", 1⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 11, stk. 1", "10", 0⟩, ⟨"§ 11, stk. 2", "10", 0⟩, ⟨"§ 11, stk. 6", "11", 1⟩, ⟨"§ 11, stk. 6", "11", 2⟩, ⟨"§ 12", "5", 0⟩, ⟨"§ 12", "11", 0⟩, ⟨"§ 12", "3", 1⟩, ⟨"§ 12", "4", 1⟩, ⟨"§ 14, stk. 1", "1", 0⟩, ⟨"§ 14, stk. 2", "1", 0⟩, ⟨"§ 15, stk. 1", "1", 0⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 15, stk. 3", "15", 1⟩, ⟨"§ 15, stk. 4", "15", 2⟩, ⟨"§ 16, stk. 1", "14", 0⟩, ⟨"§ 16, stk. 1", "15", 0⟩, ⟨"§ 17, stk. 1", "1", 1⟩, ⟨"§ 17, stk. 2", "17", 1⟩, ⟨"§ 18, stk. 1", "3", 0⟩, ⟨"§ 18, stk. 1", "4", 0⟩, ⟨"§ 18, stk. 2", "3", 0⟩, ⟨"§ 18, stk. 2", "4", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 7, stk. 1", "§ 50", "missing_para"⟩, ⟨"§ 7, stk. 1", "§ 65", "missing_para"⟩, ⟨"§ 7, stk. 1", "§ 65", "missing_para"⟩, ⟨"§ 7, stk. 1", "§ 65", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20150073730
