import DkLaw.Basic

namespace DkLaw.D.B20170083605
open DkLaw

def law : Law :=
  ⟨"B20170083605", "/eli/lta/2017/836", "BEKH",
   "Bekendtgørelse om finansiering af Bygnings- og Boligregistret (BBR) og bemyndigelse til Kombit A/S", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)) "3" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 5, []⟩ .leaf) "5" ⟨"active", 5, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 5, []⟩ (.node (.node .leaf "8" ⟨"active", 4, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "1", 2⟩, ⟨"§ 3, stk. 1", "1", 1⟩, ⟨"§ 7, stk. 3", "4", 3⟩, ⟨"§ 8, stk. 1", "7", 1⟩, ⟨"§ 8, stk. 1", "7", 4⟩, ⟨"§ 8, stk. 3", "7", 1⟩, ⟨"§ 8, stk. 4", "7", 1⟩, ⟨"§ 8, stk. 4", "9", 0⟩, ⟨"§ 9", "7", 2⟩, ⟨"§ 9", "4", 1⟩, ⟨"§ 10", "7", 1⟩, ⟨"§ 10", "7", 4⟩, ⟨"§ 12, stk. 2", "7", 1⟩, ⟨"§ 12, stk. 2", "7", 4⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20170083605
