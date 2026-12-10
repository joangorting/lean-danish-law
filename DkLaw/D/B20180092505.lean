import DkLaw.Basic

namespace DkLaw.D.B20180092505
open DkLaw

def law : Law :=
  ⟨"B20180092505", "/eli/lta/2018/925", "BEKH",
   "Bekendtgørelse om efterregulering af det kommunale beskæftigelsestilskud for 2017, midtvejsregulering af det kommunale beskæftigelsestilskud samt opgørelsen af den særlige tilskudsordning for 2018 og ", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 4, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "2" ⟨"active", 4, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5", "120", 1⟩, ⟨"§ 5", "123", 3⟩, ⟨"§ 10, stk. 1", "10", 2⟩, ⟨"§ 10, stk. 1", "10", 3⟩, ⟨"§ 10, stk. 1", "10", 4⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 10, stk. 3", "10", 2⟩, ⟨"§ 10, stk. 3", "10", 1⟩, ⟨"§ 10, stk. 4", "10", 1⟩, ⟨"§ 10, stk. 4", "10", 2⟩, ⟨"§ 10, stk. 4", "10", 3⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 5", "§ 120", "missing_para"⟩, ⟨"§ 5", "§ 123", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20180092505
