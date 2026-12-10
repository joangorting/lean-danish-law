import DkLaw.Basic

namespace DkLaw.D.B20150177005
open DkLaw

def law : Law :=
  ⟨"B20150177005", "/eli/lta/2015/1770", "BEKH",
   "Bekendtgørelse om kommunernes ret til refusion af udgifterne til ledighedsydelse efter lov om aktiv socialpolitik til personer, der er visiteret til fleksjob før den 1. juli 2014, og som deltager i ti", "",
   (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "1", 2⟩, ⟨"§ 1, stk. 4", "1", 2⟩, ⟨"§ 2", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20150177005
