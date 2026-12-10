import DkLaw.Basic

namespace DkLaw.D.B20160078905
open DkLaw

def law : Law :=
  ⟨"B20160078905", "/eli/lta/2016/789", "BEKH",
   "Bekendtgørelse om efterregulering af det kommunale beskæftigelsestilskud for 2015, midtvejsregulering af det kommunale beskæftigelsestilskud samt opgørelsen af den særlige tilskudsordning for 2016 og ", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 4, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 4, []⟩ .leaf)) "3" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5", "120", 1⟩, ⟨"§ 5", "123", 3⟩, ⟨"§ 6", "120", 1⟩, ⟨"§ 6", "123", 3⟩, ⟨"§ 11, stk. 1", "11", 2⟩, ⟨"§ 11, stk. 1", "11", 3⟩, ⟨"§ 11, stk. 1", "11", 4⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 11, stk. 3", "11", 2⟩, ⟨"§ 11, stk. 3", "11", 1⟩, ⟨"§ 11, stk. 4", "11", 1⟩, ⟨"§ 11, stk. 4", "11", 2⟩, ⟨"§ 11, stk. 4", "11", 3⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 5", "§ 120", "missing_para"⟩, ⟨"§ 5", "§ 123", "missing_para"⟩, ⟨"§ 6", "§ 120", "missing_para"⟩, ⟨"§ 6", "§ 123", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20160078905
