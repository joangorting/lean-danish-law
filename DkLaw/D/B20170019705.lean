import DkLaw.Basic

namespace DkLaw.D.B20170019705
open DkLaw

def law : Law :=
  ⟨"B20170019705", "/eli/lta/2017/197", "BEKH",
   "Bekendtgørelse for Færøerne om forsikringscertifikater som bevis for dækning af søretlige krav", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 4, []⟩ (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node .leaf "8" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 2, stk. 3", "153", 4⟩, ⟨"§ 2, stk. 3", "175", 0⟩, ⟨"§ 3, stk. 1", "153", 0⟩, ⟨"§ 4", "3", 0⟩, ⟨"§ 4", "153", 0⟩, ⟨"§ 5, stk. 1", "4", 0⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 5, stk. 3", "4", 0⟩, ⟨"§ 5, stk. 3", "2", 0⟩, ⟨"§ 7, stk. 1", "3", 0⟩, ⟨"§ 7, stk. 1", "5", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2, stk. 3", "§ 153", "missing_para"⟩, ⟨"§ 2, stk. 3", "§ 175", "missing_para"⟩, ⟨"§ 3, stk. 1", "§ 153", "missing_para"⟩, ⟨"§ 4", "§ 153", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20170019705
