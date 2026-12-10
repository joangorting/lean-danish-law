import DkLaw.Basic

namespace DkLaw.D.B20150119605
open DkLaw

def law : Law :=
  ⟨"B20150119605", "/eli/lta/2015/1196", "BEKH",
   "Bekendtgørelse om registrering og anmeldelse af ulykker m.v. i forbindelse med offshore olie- og gasaktiviteter m.v.", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 3, []⟩ (.node (.node .leaf "13" ⟨"active", 3, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "2" ⟨"active", 2, []⟩ .leaf))) "3" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 10, []⟩ .leaf) "5" ⟨"active", 4, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 7, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 4, stk. 4", "4", 1⟩, ⟨"§ 4, stk. 5", "4", 1⟩, ⟨"§ 4, stk. 6", "4", 1⟩, ⟨"§ 4, stk. 7", "4", 1⟩, ⟨"§ 4, stk. 8", "4", 1⟩, ⟨"§ 4, stk. 10", "4", 9⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 5, stk. 4", "5", 1⟩, ⟨"§ 8, stk. 2", "5", 1⟩, ⟨"§ 8, stk. 3", "5", 1⟩, ⟨"§ 8, stk. 4", "8", 1⟩, ⟨"§ 8, stk. 5", "8", 1⟩, ⟨"§ 8, stk. 5", "8", 2⟩, ⟨"§ 8, stk. 5", "8", 3⟩, ⟨"§ 8, stk. 6", "4", 6⟩, ⟨"§ 8, stk. 6", "5", 2⟩, ⟨"§ 8, stk. 7", "6", 0⟩, ⟨"§ 10", "5", 1⟩, ⟨"§ 12, stk. 1", "3", 0⟩, ⟨"§ 12, stk. 1", "4", 1⟩, ⟨"§ 12, stk. 1", "4", 2⟩, ⟨"§ 12, stk. 1", "4", 3⟩, ⟨"§ 12, stk. 1", "4", 4⟩, ⟨"§ 12, stk. 1", "4", 5⟩, ⟨"§ 12, stk. 1", "4", 6⟩, ⟨"§ 12, stk. 1", "4", 7⟩, ⟨"§ 12, stk. 1", "4", 8⟩, ⟨"§ 12, stk. 1", "5", 0⟩, ⟨"§ 12, stk. 1", "9", 0⟩, ⟨"§ 12, stk. 1", "11", 0⟩, ⟨"§ 14, stk. 1", "6", 0⟩, ⟨"§ 14, stk. 1", "7", 0⟩, ⟨"§ 14, stk. 1", "8", 7⟩, ⟨"§ 14, stk. 2", "6", 0⟩, ⟨"§ 14, stk. 2", "7", 0⟩, ⟨"§ 14, stk. 2", "8", 7⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20150119605
