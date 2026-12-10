import DkLaw.Basic

namespace DkLaw.D.B20160059905
open DkLaw

def law : Law :=
  ⟨"B20160059905", "/eli/lta/2016/599", "BEKH",
   "Bekendtgørelse om anmeldelse af elektroniske cigaretter og genopfyldningsbeholdere m.v.", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 3, []⟩ (.node (.node .leaf "13" ⟨"active", 3, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "2" ⟨"active", 3, []⟩ .leaf))) "3" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 3, []⟩ .leaf) "5" ⟨"active", 3, []⟩ (.node .leaf "6" ⟨"active", 2, []⟩ .leaf)) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 4, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "12", 1⟩, ⟨"§ 3, stk. 1", "2", 0⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 4, stk. 1", "2", 1⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 6, stk. 2", "2", 1⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 8, stk. 3", "8", 1⟩, ⟨"§ 8, stk. 4", "8", 1⟩, ⟨"§ 9", "8", 0⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 11", "10", 1⟩, ⟨"§ 11", "10", 2⟩, ⟨"§ 12, stk. 1", "2", 1⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 13, stk. 1", "12", 1⟩, ⟨"§ 13, stk. 2", "12", 1⟩, ⟨"§ 13, stk. 3", "12", 1⟩, ⟨"§ 13, stk. 3", "2", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20160059905
