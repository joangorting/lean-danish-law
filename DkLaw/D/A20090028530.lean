import DkLaw.Basic

namespace DkLaw.D.A20090028530
open DkLaw

def law : Law :=
  ⟨"A20090028530", "/eli/lta/2009/285", "LOVH",
   "Lov om projektering af fast forbindelse over Femern Bælt med tilhørende landanlæg i Danmark", "",
   (.node (.node (.node (.node (.node .leaf "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 2, []⟩ .leaf) "12" ⟨"active", 6, []⟩ (.node .leaf "13" ⟨"active", 5, []⟩ .leaf)) "14" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 3, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "18" ⟨"active", 5, []⟩ .leaf))) "19" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 4, []⟩ (.node (.node .leaf "7" ⟨"active", 5, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 5", "3", 0⟩, ⟨"§ 5", "4", 0⟩, ⟨"§ 6, stk. 1", "5", 0⟩, ⟨"§ 6, stk. 3", "5", 0⟩, ⟨"§ 7, stk. 1", "5", 0⟩, ⟨"§ 7, stk. 2", "5", 0⟩, ⟨"§ 7, stk. 4", "5", 0⟩, ⟨"§ 7, stk. 5", "5", 0⟩, ⟨"§ 7, stk. 5", "7", 1⟩, ⟨"§ 8", "7", 0⟩, ⟨"§ 8", "5", 0⟩, ⟨"§ 9", "5", 0⟩, ⟨"§ 10, stk. 1", "3", 0⟩, ⟨"§ 11, stk. 1", "3", 0⟩, ⟨"§ 11, stk. 1", "10", 2⟩, ⟨"§ 12, stk. 1", "10", 0⟩, ⟨"§ 12, stk. 6", "10", 0⟩, ⟨"§ 13, stk. 1", "10", 0⟩, ⟨"§ 13, stk. 2", "10", 0⟩, ⟨"§ 13, stk. 3", "10", 0⟩, ⟨"§ 13, stk. 3", "13", 2⟩, ⟨"§ 13, stk. 4", "13", 1⟩, ⟨"§ 13, stk. 4", "13", 2⟩, ⟨"§ 13, stk. 4", "13", 3⟩, ⟨"§ 13, stk. 5", "13", 4⟩, ⟨"§ 15, stk. 1", "3", 0⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 15, stk. 3", "15", 1⟩, ⟨"§ 16", "5", 0⟩, ⟨"§ 17", "5", 0⟩, ⟨"§ 18, stk. 1", "5", 0⟩, ⟨"§ 18, stk. 2", "5", 0⟩, ⟨"§ 18, stk. 2", "3", 2⟩, ⟨"§ 18, stk. 3", "5", 0⟩, ⟨"§ 18, stk. 3", "3", 3⟩, ⟨"§ 18, stk. 4", "5", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20090028530
