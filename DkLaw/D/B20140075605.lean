import DkLaw.Basic

namespace DkLaw.D.B20140075605
open DkLaw

def law : Law :=
  ⟨"B20140075605", "/eli/lta/2014/756", "BEKH",
   "Bekendtgørelse om master-feeder-strukturer m.v.", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 2, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 3, []⟩ (.node .leaf "18" ⟨"active", 2, []⟩ .leaf))) "19" ⟨"active", 4, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 2, []⟩ (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 2, stk. 1", "3", 0⟩, ⟨"§ 2, stk. 1", "9", 0⟩, ⟨"§ 2, stk. 2", "5", 5⟩, ⟨"§ 2, stk. 2", "10", 0⟩, ⟨"§ 2, stk. 2", "15", 0⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 3", "2", 1⟩, ⟨"§ 4", "2", 1⟩, ⟨"§ 5, stk. 1", "2", 1⟩, ⟨"§ 6", "2", 1⟩, ⟨"§ 7", "2", 1⟩, ⟨"§ 8", "2", 1⟩, ⟨"§ 9, stk. 1", "2", 1⟩, ⟨"§ 9, stk. 2", "2", 1⟩, ⟨"§ 10", "2", 1⟩, ⟨"§ 10", "11", 0⟩, ⟨"§ 10", "15", 0⟩, ⟨"§ 11", "2", 2⟩, ⟨"§ 12", "2", 2⟩, ⟨"§ 13, stk. 1", "2", 2⟩, ⟨"§ 14", "2", 2⟩, ⟨"§ 15", "2", 2⟩, ⟨"§ 16", "2", 2⟩, ⟨"§ 17, stk. 1", "16", 0⟩, ⟨"§ 17, stk. 2", "16", 0⟩, ⟨"§ 17, stk. 3", "16", 0⟩, ⟨"§ 18, stk. 1", "2", 1⟩, ⟨"§ 18, stk. 1", "9", 0⟩, ⟨"§ 18, stk. 1", "16", 0⟩, ⟨"§ 18, stk. 2", "2", 2⟩, ⟨"§ 19, stk. 4", "19", 1⟩, ⟨"§ 19, stk. 4", "19", 2⟩, ⟨"§ 20", "3", 0⟩, ⟨"§ 20", "4", 0⟩, ⟨"§ 20", "5", 1⟩, ⟨"§ 20", "6", 0⟩, ⟨"§ 20", "12", 0⟩, ⟨"§ 20", "13", 1⟩, ⟨"§ 20", "14", 0⟩, ⟨"§ 20", "18", 0⟩, ⟨"§ 20", "19", 1⟩, ⟨"§ 20", "19", 2⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2, stk. 2", "§ 5, stk. 5", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20140075605
