import DkLaw.Basic

namespace DkLaw.D.B20160055105
open DkLaw

def law : Law :=
  ⟨"B20160055105", "/eli/lta/2016/551", "BEKH",
   "Bekendtgørelse om godkendelse af og tilsyn med trafikledelsesordninger på offentlige flyvepladsers områder og opkrævning af betalinger herfor", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 4, []⟩ .leaf)) "4" ⟨"active", 6, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 4, []⟩ .leaf) "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 6, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 1", "3", 0⟩, ⟨"§ 4, stk. 5", "4", 4⟩, ⟨"§ 4, stk. 6", "4", 4⟩, ⟨"§ 5, stk. 1", "2", 0⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 6, stk. 3", "3", 0⟩, ⟨"§ 6, stk. 3", "5", 0⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 6, stk. 3", "7", 0⟩, ⟨"§ 6, stk. 3", "8", 0⟩, ⟨"§ 6, stk. 4", "9", 3⟩, ⟨"§ 7, stk. 2", "3", 2⟩, ⟨"§ 7, stk. 2", "3", 3⟩, ⟨"§ 7, stk. 2", "3", 4⟩, ⟨"§ 7, stk. 2", "4", 2⟩, ⟨"§ 7, stk. 2", "4", 3⟩, ⟨"§ 7, stk. 2", "4", 4⟩, ⟨"§ 7, stk. 2", "4", 5⟩, ⟨"§ 7, stk. 5", "4", 4⟩, ⟨"§ 9, stk. 1", "3", 0⟩, ⟨"§ 9, stk. 3", "3", 0⟩, ⟨"§ 9, stk. 3", "5", 0⟩, ⟨"§ 9, stk. 3", "6", 1⟩, ⟨"§ 9, stk. 3", "7", 0⟩, ⟨"§ 9, stk. 3", "8", 0⟩, ⟨"§ 10, stk. 1", "3", 2⟩, ⟨"§ 10, stk. 1", "3", 4⟩, ⟨"§ 10, stk. 1", "4", 3⟩, ⟨"§ 10, stk. 1", "6", 1⟩, ⟨"§ 10, stk. 1", "9", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20160055105
