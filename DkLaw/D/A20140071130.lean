import DkLaw.Basic

namespace DkLaw.D.A20140071130
open DkLaw

def law : Law :=
  ⟨"A20140071130", "/eli/lta/2014/711", "LOVH",
   "Lov om registrerede socialøkonomiske virksomheder", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "12" ⟨"active", 2, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 5, []⟩ (.node .leaf "18" ⟨"active", 2, []⟩ .leaf))) "19" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 3, []⟩ .leaf) "20" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 5, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "13", 0⟩, ⟨"§ 2, stk. 2", "13", 0⟩, ⟨"§ 3, stk. 2", "13", 0⟩, ⟨"§ 5, stk. 1", "5", 2⟩, ⟨"§ 6", "5", 1⟩, ⟨"§ 7, stk. 2", "4", 0⟩, ⟨"§ 7, stk. 2", "5", 0⟩, ⟨"§ 7, stk. 2", "8", 0⟩, ⟨"§ 7, stk. 2", "9", 0⟩, ⟨"§ 7, stk. 2", "10", 2⟩, ⟨"§ 8, stk. 3", "5", 1⟩, ⟨"§ 8, stk. 5", "8", 3⟩, ⟨"§ 10, stk. 1", "5", 1⟩, ⟨"§ 10, stk. 2", "5", 1⟩, ⟨"§ 10, stk. 3", "5", 1⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 12, stk. 2", "2", 0⟩, ⟨"§ 12, stk. 2", "7", 0⟩, ⟨"§ 12, stk. 2", "6", 0⟩, ⟨"§ 12, stk. 2", "8", 0⟩, ⟨"§ 12, stk. 2", "13", 0⟩, ⟨"§ 13", "2", 0⟩, ⟨"§ 13", "7", 0⟩, ⟨"§ 13", "6", 0⟩, ⟨"§ 13", "8", 0⟩, ⟨"§ 17, stk. 1", "2", 1⟩, ⟨"§ 17, stk. 2", "5", 1⟩, ⟨"§ 17, stk. 3", "10", 1⟩, ⟨"§ 17, stk. 3", "10", 2⟩, ⟨"§ 17, stk. 4", "10", 3⟩, ⟨"§ 18, stk. 2", "2", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20140071130
