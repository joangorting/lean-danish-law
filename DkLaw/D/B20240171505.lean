import DkLaw.Basic

namespace DkLaw.D.B20240171505
open DkLaw

def law : Law :=
  ⟨"B20240171505", "/eli/lta/2024/1715", "BEKH",
   "Bekendtgørelse om formål, kompetencemål og opmærksomhedspunkter for folkeskolens fag og emner (Fælles Mål)", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node (.node .leaf "12" ⟨"active", 3, []⟩ .leaf) "13" ⟨"active", 3, []⟩ .leaf)) "14" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 3, []⟩ .leaf) "16" ⟨"active", 3, []⟩ .leaf) "17" ⟨"active", 3, []⟩ (.node .leaf "18" ⟨"active", 3, []⟩ .leaf))) "19" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 3, []⟩ .leaf) "20" ⟨"active", 3, []⟩ .leaf) "21" ⟨"active", 3, []⟩ (.node (.node .leaf "22" ⟨"active", 3, []⟩ .leaf) "23" ⟨"active", 3, []⟩ .leaf)) "24" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "25" ⟨"active", 3, []⟩ .leaf) "26" ⟨"active", 3, []⟩ .leaf) "27" ⟨"active", 3, []⟩ (.node .leaf "28" ⟨"active", 3, []⟩ .leaf)))) "29" ⟨"active", 3, []⟩ (.node (.node (.node (.node (.node .leaf "3" ⟨"active", 3, []⟩ .leaf) "30" ⟨"active", 4, []⟩ .leaf) "31" ⟨"active", 4, []⟩ (.node (.node .leaf "32" ⟨"active", 4, []⟩ .leaf) "33" ⟨"active", 4, []⟩ .leaf)) "34" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "35" ⟨"active", 4, []⟩ .leaf) "36" ⟨"active", 4, []⟩ .leaf) "37" ⟨"active", 4, []⟩ (.node .leaf "38" ⟨"active", 4, []⟩ .leaf))) "39" ⟨"active", 4, []⟩ (.node (.node (.node (.node .leaf "4" ⟨"active", 3, []⟩ .leaf) "40" ⟨"active", 4, []⟩ .leaf) "41" ⟨"active", 1, []⟩ (.node (.node .leaf "42" ⟨"active", 1, []⟩ .leaf) "43" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "2", 0⟩, ⟨"§ 1, stk. 1", "40", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240171505
