import DkLaw.Basic

namespace DkLaw.D.B20140057005
open DkLaw

def law : Law :=
  ⟨"B20140057005", "/eli/lta/2014/570", "BEKH",
   "Bekendtgørelse om overførsel af flydende last mellem skibe på dansk og grønlandsk søterritorium (STS-operationer)", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 4, []⟩ (.node .leaf "11" ⟨"active", 5, []⟩ .leaf)) "12" ⟨"active", 5, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)) "3" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 11, []⟩ .leaf) "5" ⟨"active", 3, []⟩ (.node .leaf "6" ⟨"active", 2, []⟩ .leaf)) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 8", "4", 5⟩, ⟨"§ 4, stk. 8", "4", 6⟩, ⟨"§ 4, stk. 8", "4", 7⟩, ⟨"§ 4, stk. 10", "4", 3⟩, ⟨"§ 4, stk. 10", "4", 4⟩, ⟨"§ 4, stk. 10", "4", 5⟩, ⟨"§ 4, stk. 10", "4", 6⟩, ⟨"§ 4, stk. 10", "4", 7⟩, ⟨"§ 5, stk. 3", "7", 2⟩, ⟨"§ 5, stk. 3", "10", 1⟩, ⟨"§ 10, stk. 2", "4", 0⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 10, stk. 3", "10", 2⟩, ⟨"§ 10, stk. 3", "10", 1⟩, ⟨"§ 10, stk. 4", "10", 2⟩, ⟨"§ 11, stk. 3", "11", 2⟩, ⟨"§ 12, stk. 2", "11", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20140057005
