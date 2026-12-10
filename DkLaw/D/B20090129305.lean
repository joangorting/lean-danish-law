import DkLaw.Basic

namespace DkLaw.D.B20090129305
open DkLaw

def law : Law :=
  ⟨"B20090129305", "/eli/lta/2009/1293", "BEKH",
   "Bekendtgørelse om fremgangsmåden ved meddelelse af dyrlægeautorisation m.v.", "",
   (.node (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 4, []⟩ .leaf) "4" ⟨"active", 3, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "2", 0⟩, ⟨"§ 3, stk. 4", "3", 1⟩, ⟨"§ 3, stk. 4", "3", 2⟩, ⟨"§ 5", "3", 3⟩, ⟨"§ 5", "4", 1⟩, ⟨"§ 5", "4", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20090129305
