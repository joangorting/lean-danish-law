import DkLaw.Basic

namespace DkLaw.D.B20160068505
open DkLaw

def law : Law :=
  ⟨"B20160068505", "/eli/lta/2016/685", "BEKH",
   "Bekendtgørelse om fritagelse for tilslutning til og betaling for fælles programforsyning i fællesantenneanlæg", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 7, []⟩ (.node .leaf "8" ⟨"active", 3, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "3", 0⟩, ⟨"§ 1, stk. 1", "5", 0⟩, ⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 1, stk. 4", "3", 0⟩, ⟨"§ 1, stk. 4", "5", 0⟩, ⟨"§ 1, stk. 4", "1", 1⟩, ⟨"§ 2, stk. 1", "1", 1⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 3, stk. 1", "1", 0⟩, ⟨"§ 3, stk. 2", "1", 0⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 4, stk. 1", "1", 0⟩, ⟨"§ 4, stk. 2", "1", 0⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 5, stk. 1", "1", 0⟩, ⟨"§ 5, stk. 1", "3", 0⟩, ⟨"§ 5, stk. 1", "4", 0⟩, ⟨"§ 5, stk. 2", "1", 0⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 6, stk. 1", "3", 0⟩, ⟨"§ 6, stk. 1", "5", 0⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 7, stk. 1", "1", 0⟩, ⟨"§ 7, stk. 1", "6", 0⟩, ⟨"§ 7, stk. 2", "3", 0⟩, ⟨"§ 7, stk. 2", "5", 0⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 7, stk. 3", "1", 0⟩, ⟨"§ 7, stk. 3", "6", 0⟩, ⟨"§ 7, stk. 4", "1", 0⟩, ⟨"§ 7, stk. 4", "1", 3⟩, ⟨"§ 7, stk. 4", "3", 0⟩, ⟨"§ 7, stk. 4", "5", 0⟩, ⟨"§ 7, stk. 4", "6", 0⟩, ⟨"§ 7, stk. 4", "2", 0⟩, ⟨"§ 7, stk. 6", "2", 0⟩, ⟨"§ 8, stk. 2", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20160068505
