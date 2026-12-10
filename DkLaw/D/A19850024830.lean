import DkLaw.Basic

namespace DkLaw.D.A19850024830
open DkLaw

def law : Law :=
  ⟨"A19850024830", "/eli/lta/1985/248", "LOVH",
   "Lov om omprioritering m.m. af visse almennyttige boligafdelinger og om ændring af lov om realkreditinstitutter og lov om boligbyggeri", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 6, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 1, []⟩ (.node .leaf "16" ⟨"active", 1, []⟩ .leaf))) "17" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 4, []⟩ .leaf) "8" ⟨"active", 5, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 1, stk. 3", "2", 0⟩, ⟨"§ 1, stk. 5", "1", 1⟩, ⟨"§ 1, stk. 6", "1", 5⟩, ⟨"§ 7, stk. 1", "6", 0⟩, ⟨"§ 7, stk. 2", "6", 0⟩, ⟨"§ 7, stk. 3", "7", 1⟩, ⟨"§ 7, stk. 4", "6", 0⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 8, stk. 3", "10", 0⟩, ⟨"§ 8, stk. 3", "11", 0⟩, ⟨"§ 8, stk. 3", "8", 1⟩, ⟨"§ 8, stk. 4", "5", 0⟩, ⟨"§ 8, stk. 4", "8", 1⟩, ⟨"§ 8, stk. 5", "8", 1⟩, ⟨"§ 9", "10", 0⟩, ⟨"§ 9", "11", 0⟩, ⟨"§ 10, stk. 1", "8", 0⟩, ⟨"§ 10, stk. 2", "9", 0⟩, ⟨"§ 10, stk. 4", "8", 0⟩, ⟨"§ 10, stk. 4", "11", 3⟩, ⟨"§ 10, stk. 4", "10", 1⟩, ⟨"§ 11, stk. 1", "10", 4⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 15", "54 a", 2⟩, ⟨"§ 17", "6", 0⟩, ⟨"§ 18", "14", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1, stk. 3", "§ 2", "missing_para"⟩, ⟨"§ 15", "§ 54 a", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A19850024830
