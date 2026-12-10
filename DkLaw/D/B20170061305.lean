import DkLaw.Basic

namespace DkLaw.D.B20170061305
open DkLaw

def law : Law :=
  ⟨"B20170061305", "/eli/lta/2017/613", "BEKH",
   "Bekendtgørelse om administration af og kontrol med Det Europæiske Fællesskabs forordninger om ordninger under den Fælles Landbrugspolitik finansieret af Den Europæiske Garantifond for Landbruget m.v.", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 4, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "15" ⟨"active", 1, []⟩ .leaf))) "16" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 4, []⟩ .leaf) "18" ⟨"active", 3, []⟩ (.node .leaf "19" ⟨"active", 1, []⟩ .leaf)) "2" ⟨"active", 2, []⟩ (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 2, []⟩ .leaf))) "22" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "23" ⟨"active", 3, []⟩ .leaf) "24" ⟨"active", 3, []⟩ (.node .leaf "25" ⟨"active", 1, []⟩ .leaf)) "26" ⟨"active", 1, []⟩ (.node (.node .leaf "27" ⟨"active", 2, []⟩ .leaf) "28" ⟨"active", 2, []⟩ .leaf)) "3" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 4, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "1", 1⟩, ⟨"§ 2, stk. 1", "1", 2⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 3, stk. 1", "2", 1⟩, ⟨"§ 6", "18", 0⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 18, stk. 3", "12", 1⟩, ⟨"§ 18, stk. 3", "18", 1⟩, ⟨"§ 19", "18", 1⟩, ⟨"§ 19", "21", 0⟩, ⟨"§ 21, stk. 2", "26", 0⟩, ⟨"§ 22", "20", 0⟩, ⟨"§ 22", "21", 0⟩, ⟨"§ 23, stk. 1", "20", 0⟩, ⟨"§ 23, stk. 1", "21", 0⟩, ⟨"§ 23, stk. 1", "24", 0⟩, ⟨"§ 23, stk. 2", "23", 1⟩, ⟨"§ 24, stk. 1", "23", 1⟩, ⟨"§ 24, stk. 3", "24", 1⟩, ⟨"§ 25", "19", 0⟩, ⟨"§ 26", "19", 0⟩, ⟨"§ 27, stk. 1", "19", 0⟩, ⟨"§ 27, stk. 1", "20", 0⟩, ⟨"§ 27, stk. 1", "21", 0⟩, ⟨"§ 27, stk. 1", "25", 0⟩, ⟨"§ 27, stk. 2", "11", 0⟩, ⟨"§ 27, stk. 2", "12", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20170061305
