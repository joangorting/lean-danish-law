import DkLaw.Basic

namespace DkLaw.D.B20170027305
open DkLaw

def law : Law :=
  ⟨"B20170027305", "/eli/lta/2017/273", "BEKH",
   "Bekendtgørelse om Finanstilsynets certificering af statsautoriserede revisorer (løggildur grannskoðari) som underskrivende revisor på Færøerne for færøske kreditinstitutter", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 6, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 4, []⟩ (.node (.node .leaf "3" ⟨"active", 4, []⟩ .leaf) "4" ⟨"active", 7, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 4, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "3", 0⟩, ⟨"§ 1, stk. 1", "10", 0⟩, ⟨"§ 1, stk. 1", "5", 0⟩, ⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 1, stk. 5", "1", 1⟩, ⟨"§ 2, stk. 1", "3", 1⟩, ⟨"§ 2, stk. 1", "10", 0⟩, ⟨"§ 2, stk. 2", "3", 1⟩, ⟨"§ 2, stk. 2", "10", 0⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 2, stk. 3", "3", 1⟩, ⟨"§ 2, stk. 3", "10", 0⟩, ⟨"§ 2, stk. 4", "3", 1⟩, ⟨"§ 2, stk. 4", "10", 3⟩, ⟨"§ 3, stk. 1", "2", 3⟩, ⟨"§ 3, stk. 1", "2", 1⟩, ⟨"§ 3, stk. 1", "2", 2⟩, ⟨"§ 3, stk. 1", "1", 1⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 3, stk. 4", "7", 0⟩, ⟨"§ 4, stk. 1", "1", 3⟩, ⟨"§ 4, stk. 1", "3", 0⟩, ⟨"§ 4, stk. 1", "3", 1⟩, ⟨"§ 4, stk. 2", "7", 3⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 4, stk. 2", "4", 4⟩, ⟨"§ 4, stk. 2", "4", 3⟩, ⟨"§ 4, stk. 2", "4", 7⟩, ⟨"§ 4, stk. 3", "3", 0⟩, ⟨"§ 4, stk. 3", "4", 2⟩, ⟨"§ 5", "3", 1⟩, ⟨"§ 5", "10", 2⟩, ⟨"§ 5", "10", 3⟩, ⟨"§ 6, stk. 2", "3", 0⟩, ⟨"§ 7, stk. 1", "15", 0⟩, ⟨"§ 7, stk. 2", "3", 0⟩, ⟨"§ 7, stk. 2", "3", 2⟩, ⟨"§ 7, stk. 2", "10", 0⟩, ⟨"§ 7, stk. 3", "4", 5⟩, ⟨"§ 7, stk. 3", "7", 2⟩, ⟨"§ 7, stk. 4", "7", 2⟩, ⟨"§ 8", "1", 3⟩, ⟨"§ 8", "5", 0⟩, ⟨"§ 8", "6", 2⟩, ⟨"§ 10, stk. 1", "2", 1⟩, ⟨"§ 10, stk. 1", "2", 2⟩, ⟨"§ 10, stk. 1", "3", 1⟩, ⟨"§ 10, stk. 2", "2", 1⟩, ⟨"§ 10, stk. 2", "2", 2⟩, ⟨"§ 10, stk. 2", "3", 1⟩, ⟨"§ 10, stk. 3", "3", 1⟩, ⟨"§ 10, stk. 3", "10", 1⟩, ⟨"§ 10, stk. 3", "10", 2⟩, ⟨"§ 10, stk. 3", "10", 3⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 7, stk. 1", "§ 15", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20170027305
