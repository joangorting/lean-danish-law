import DkLaw.Basic

namespace DkLaw.D.B20200178305
open DkLaw

def law : Law :=
  ⟨"B20200178305", "/eli/lta/2020/1783", "BEKH",
   "Bekendtgørelse om efterfølgende af- og nedskrivninger m.v.", "",
   (.node (.node (.node .leaf "1" ⟨"active", 9, []⟩ .leaf) "2" ⟨"active", 4, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 1, stk. 4", "1", 1⟩, ⟨"§ 1, stk. 5", "1", 1⟩, ⟨"§ 1, stk. 5", "1", 8⟩, ⟨"§ 1, stk. 6", "1", 1⟩, ⟨"§ 1, stk. 6", "1", 5⟩, ⟨"§ 1, stk. 7", "1", 1⟩, ⟨"§ 1, stk. 7", "1", 5⟩, ⟨"§ 1, stk. 8", "1", 5⟩, ⟨"§ 1, stk. 8", "1", 6⟩, ⟨"§ 1, stk. 8", "1", 7⟩, ⟨"§ 1, stk. 9", "1", 5⟩, ⟨"§ 1, stk. 9", "1", 6⟩, ⟨"§ 1, stk. 9", "1", 7⟩, ⟨"§ 2, stk. 4", "2", 1⟩, ⟨"§ 2, stk. 4", "2", 2⟩, ⟨"§ 2, stk. 4", "2", 3⟩, ⟨"§ 2, stk. 4", "1", 9⟩, ⟨"§ 3, stk. 1", "3", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20200178305
