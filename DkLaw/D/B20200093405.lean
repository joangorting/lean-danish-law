import DkLaw.Basic

namespace DkLaw.D.B20200093405
open DkLaw

def law : Law :=
  ⟨"B20200093405", "/eli/lta/2020/934", "BEKH",
   "Bekendtgørelse om anmeldelse, registrering, stempling af og kontrol med varer af ædle metaller", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 5, []⟩ .leaf) "13" ⟨"active", 2, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 3, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 3, []⟩ (.node .leaf "18" ⟨"active", 4, []⟩ .leaf))) "19" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 5, []⟩ .leaf) "20" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 4, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 5", "15", 1⟩, ⟨"§ 3, stk. 2", "1", 1⟩, ⟨"§ 8, stk. 3", "8", 1⟩, ⟨"§ 8, stk. 3", "8", 2⟩, ⟨"§ 8, stk. 4", "8", 2⟩, ⟨"§ 9, stk. 1", "7", 0⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 12, stk. 5", "16", 0⟩, ⟨"§ 14", "10", 0⟩, ⟨"§ 14", "13", 0⟩, ⟨"§ 15, stk. 1", "2", 5⟩, ⟨"§ 15, stk. 3", "15", 1⟩, ⟨"§ 16", "15", 1⟩, ⟨"§ 17, stk. 2", "17", 1⟩, ⟨"§ 17, stk. 3", "17", 1⟩, ⟨"§ 19", "3", 0⟩, ⟨"§ 19", "4", 2⟩, ⟨"§ 19", "11", 0⟩, ⟨"§ 19", "13", 1⟩, ⟨"§ 19", "7", 0⟩, ⟨"§ 19", "12", 5⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20200093405
