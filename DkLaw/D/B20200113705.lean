import DkLaw.Basic

namespace DkLaw.D.B20200113705
open DkLaw

def law : Law :=
  ⟨"B20200113705", "/eli/lta/2020/1137", "BEKH",
   "Bekendtgørelse om kompensation for faktiske omkostninger til rejseudbydere og formidlere for udenlandske rejsearrangører som følge af COVID-19, tilskud til fondskassen for pakkerejser og sammensatte r", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 3, []⟩ (.node .leaf "15" ⟨"active", 1, []⟩ .leaf))) "16" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 3, []⟩ .leaf) "18" ⟨"active", 4, []⟩ (.node .leaf "19" ⟨"active", 1, []⟩ .leaf)) "2" ⟨"active", 1, []⟩ (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 1, []⟩ .leaf))) "22" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "23" ⟨"active", 1, []⟩ .leaf) "24" ⟨"active", 6, []⟩ (.node .leaf "25" ⟨"active", 1, []⟩ .leaf)) "26" ⟨"active", 1, []⟩ (.node (.node .leaf "27" ⟨"active", 1, []⟩ .leaf) "28" ⟨"active", 1, []⟩ .leaf)) "3" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 2, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "2", 0⟩, ⟨"§ 12, stk. 1", "16", 1⟩, ⟨"§ 12, stk. 1", "16", 2⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 15", "9", 0⟩, ⟨"§ 15", "10", 0⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 16, stk. 3", "8", 2⟩, ⟨"§ 17, stk. 1", "20", 0⟩, ⟨"§ 17, stk. 1", "21", 0⟩, ⟨"§ 18, stk. 1", "20", 0⟩, ⟨"§ 18, stk. 1", "21", 0⟩, ⟨"§ 19", "1", 0⟩, ⟨"§ 19", "2", 0⟩, ⟨"§ 20", "17", 0⟩, ⟨"§ 20", "19", 0⟩, ⟨"§ 22", "18", 0⟩, ⟨"§ 24, stk. 3", "21", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20200113705
