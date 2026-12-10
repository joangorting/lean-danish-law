import DkLaw.Basic

namespace DkLaw.D.B20160005305
open DkLaw

def law : Law :=
  ⟨"B20160005305", "/eli/lta/2016/53", "BEKH",
   "Bekendtgørelse om anerkendelse af visse uddannelses- og erhvervsmæssige kvalifikationer m.v.", "Anerkendelsesbekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 5, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node (.node .leaf "12" ⟨"active", 4, []⟩ .leaf) "13" ⟨"active", 3, []⟩ .leaf)) "14" ⟨"active", 7, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 8, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 6, []⟩ (.node .leaf "18" ⟨"active", 2, []⟩ .leaf))) "19" ⟨"active", 5, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 5, []⟩ .leaf) "20" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 6, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 5", "3", 0⟩, ⟨"§ 2, stk. 5", "4", 0⟩, ⟨"§ 7, stk. 2", "6", 1⟩, ⟨"§ 7, stk. 3", "7", 2⟩, ⟨"§ 7, stk. 4", "7", 2⟩, ⟨"§ 7, stk. 4", "7", 3⟩, ⟨"§ 7, stk. 5", "7", 2⟩, ⟨"§ 7, stk. 5", "7", 3⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 11, stk. 2", "10", 3⟩, ⟨"§ 12, stk. 2", "10", 3⟩, ⟨"§ 13, stk. 2", "6", 1⟩, ⟨"§ 14, stk. 6", "14", 2⟩, ⟨"§ 14, stk. 6", "14", 3⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 17, stk. 4", "17", 1⟩, ⟨"§ 17, stk. 6", "17", 1⟩, ⟨"§ 17, stk. 6", "17", 2⟩, ⟨"§ 17, stk. 6", "17", 3⟩, ⟨"§ 17, stk. 6", "17", 4⟩, ⟨"§ 17, stk. 6", "17", 5⟩, ⟨"§ 18, stk. 2", "17", 3⟩, ⟨"§ 18, stk. 2", "17", 4⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20160005305
