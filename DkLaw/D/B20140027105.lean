import DkLaw.Basic

namespace DkLaw.D.B20140027105
open DkLaw

def law : Law :=
  ⟨"B20140027105", "/eli/lta/2014/271", "BEKH",
   "Bekendtgørelse om særlige betingelser for godkendelse af udbud af erhvervsakademiuddannelser, professionsbacheloruddannelser, akademiuddannelser og diplomuddannelser", "",
   (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 6, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "2", 0⟩, ⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 1, stk. 3", "1", 2⟩, ⟨"§ 2, stk. 3", "2", 2⟩, ⟨"§ 2, stk. 4", "2", 3⟩, ⟨"§ 2, stk. 4", "2", 2⟩, ⟨"§ 2, stk. 5", "2", 1⟩, ⟨"§ 2, stk. 5", "2", 2⟩, ⟨"§ 2, stk. 6", "2", 5⟩, ⟨"§ 4", "3", 2⟩, ⟨"§ 4", "3", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20140027105
