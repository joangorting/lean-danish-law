import DkLaw.Basic

namespace DkLaw.D.B20170149905
open DkLaw

def law : Law :=
  ⟨"B20170149905", "/eli/lta/2017/1499", "BEKH",
   "Bekendtgørelse for Færøerne om et autorisationsregister og offentliggørelse af afgørelser m.v. i tilsynssager på psykologområdet", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 6, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 4, []⟩ .leaf) "9" ⟨"active", 6, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 2, stk. 1", "79", 1⟩, ⟨"§ 2, stk. 1", "79", 4⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 3", "79", 1⟩, ⟨"§ 3", "79", 4⟩, ⟨"§ 4, stk. 1", "3", 0⟩, ⟨"§ 4, stk. 2", "3", 0⟩, ⟨"§ 5, stk. 1", "3", 0⟩, ⟨"§ 5, stk. 2", "3", 0⟩, ⟨"§ 5, stk. 3", "3", 0⟩, ⟨"§ 5, stk. 4", "3", 0⟩, ⟨"§ 5, stk. 5", "3", 0⟩, ⟨"§ 5, stk. 6", "3", 0⟩, ⟨"§ 7", "6", 0⟩, ⟨"§ 9, stk. 1", "6", 0⟩, ⟨"§ 9, stk. 2", "6", 0⟩, ⟨"§ 9, stk. 3", "6", 0⟩, ⟨"§ 9, stk. 4", "6", 0⟩, ⟨"§ 9, stk. 5", "6", 0⟩, ⟨"§ 9, stk. 6", "6", 0⟩, ⟨"§ 11, stk. 2", "6", 0⟩, ⟨"§ 11, stk. 2", "9", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2, stk. 1", "§ 79", "missing_para"⟩, ⟨"§ 2, stk. 1", "§ 79", "missing_para"⟩, ⟨"§ 3", "§ 79", "missing_para"⟩, ⟨"§ 3", "§ 79", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20170149905
