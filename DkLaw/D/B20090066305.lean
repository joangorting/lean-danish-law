import DkLaw.Basic

namespace DkLaw.D.B20090066305
open DkLaw

def law : Law :=
  ⟨"B20090066305", "/eli/lta/2009/663", "BEKH",
   "Bekendtgørelse om beregningen af det kommunale beskæftigelsestilskud for 2010", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 5, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node .leaf "8" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "4", 0⟩, ⟨"§ 3, stk. 2", "5", 0⟩, ⟨"§ 3, stk. 3", "6", 0⟩, ⟨"§ 4, stk. 2", "5", 2⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 5, stk. 1", "117 b", 3⟩, ⟨"§ 5, stk. 1", "17 b", 0⟩, ⟨"§ 5, stk. 1", "76", 0⟩, ⟨"§ 5, stk. 1", "77", 0⟩, ⟨"§ 5, stk. 1", "100", 0⟩, ⟨"§ 5, stk. 1", "117 b", 2⟩, ⟨"§ 5, stk. 1", "123", 0⟩, ⟨"§ 5, stk. 2", "99", 0⟩, ⟨"§ 5, stk. 2", "5", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 5, stk. 1", "§ 117 b", "missing_para"⟩, ⟨"§ 5, stk. 1", "§ 17 b", "missing_para"⟩, ⟨"§ 5, stk. 1", "§ 76", "missing_para"⟩, ⟨"§ 5, stk. 1", "§ 77", "missing_para"⟩, ⟨"§ 5, stk. 1", "§ 100", "missing_para"⟩, ⟨"§ 5, stk. 1", "§ 117 b", "missing_para"⟩, ⟨"§ 5, stk. 1", "§ 123", "missing_para"⟩, ⟨"§ 5, stk. 2", "§ 99", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20090066305
