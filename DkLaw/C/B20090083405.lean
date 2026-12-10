import DkLaw.Basic
import DkLaw.D.A20200011629
import DkLaw.D.A20200090830
import DkLaw.D.A20200128129
import DkLaw.D.A20210042530
import DkLaw.D.A20220034130
import DkLaw.D.A20230038629
import DkLaw.D.A20240005329
import DkLaw.D.A20250125429
import DkLaw.D.A20260028529
import DkLaw.D.A20260043229
import DkLaw.D.B20250060205

namespace DkLaw.C.B20090083405
open DkLaw

def extRefs_A20200011629_0 : List ExtParaRef := [⟨"§ 40, stk. 2", "A20200011629", "2", 0⟩]
def expectedExtFaults_A20200011629_0 : List ParaFault := []
theorem ext_verified_A20200011629_0 : checkExtParaRefsTo DkLaw.D.A20200011629.law extRefs_A20200011629_0 = expectedExtFaults_A20200011629_0 := by decide +kernel

def extRefs_A20200090830_0 : List ExtParaRef := [⟨"§ 33", "A20200090830", "10", 1⟩, ⟨"§ 33", "A20200090830", "10", 11⟩, ⟨"§ 33", "A20200090830", "10 a", 1⟩, ⟨"§ 33", "A20200090830", "10", 0⟩, ⟨"§ 35, stk. 2", "A20200090830", "10", 1⟩, ⟨"§ 35, stk. 2", "A20200090830", "33", 0⟩, ⟨"Indledning (hjemmel)", "A20200090830", "4", 2⟩]
def expectedExtFaults_A20200090830_0 : List ParaFault := [⟨"§ 33", "A20200090830 § 10, stk. 11", "stk_out_of_range"⟩, ⟨"§ 33", "A20200090830 § 10 a", "missing_para"⟩, ⟨"Indledning (hjemmel)", "A20200090830 § 4, stk. 2", "stk_out_of_range"⟩]
theorem ext_verified_A20200090830_0 : checkExtParaRefsTo DkLaw.D.A20200090830.law extRefs_A20200090830_0 = expectedExtFaults_A20200090830_0 := by decide +kernel

def extRefs_A20200128129_0 : List ExtParaRef := [⟨"§ 36, stk. 1", "A20200128129", "13", 0⟩, ⟨"§ 36, stk. 1", "A20200128129", "17", 0⟩, ⟨"Indledning (hjemmel)", "A20200128129", "17", 2⟩]
def expectedExtFaults_A20200128129_0 : List ParaFault := []
theorem ext_verified_A20200128129_0 : checkExtParaRefsTo DkLaw.D.A20200128129.law extRefs_A20200128129_0 = expectedExtFaults_A20200128129_0 := by decide +kernel

def extRefs_A20210042530_0 : List ExtParaRef := [⟨"§ 6, stk. 3", "A20210042530", "49 a", 3⟩]
def expectedExtFaults_A20210042530_0 : List ParaFault := [⟨"§ 6, stk. 3", "A20210042530 § 49 a", "missing_para"⟩]
theorem ext_verified_A20210042530_0 : checkExtParaRefsTo DkLaw.D.A20210042530.law extRefs_A20210042530_0 = expectedExtFaults_A20210042530_0 := by decide +kernel

def extRefs_A20220034130_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20220034130", "104", 0⟩]
def expectedExtFaults_A20220034130_0 : List ParaFault := []
theorem ext_verified_A20220034130_0 : checkExtParaRefsTo DkLaw.D.A20220034130.law extRefs_A20220034130_0 = expectedExtFaults_A20220034130_0 := by decide +kernel

def extRefs_A20230038629_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230038629", "27", 4⟩]
def expectedExtFaults_A20230038629_0 : List ParaFault := []
theorem ext_verified_A20230038629_0 : checkExtParaRefsTo DkLaw.D.A20230038629.law extRefs_A20230038629_0 = expectedExtFaults_A20230038629_0 := by decide +kernel

def extRefs_A20240005329_0 : List ExtParaRef := [⟨"§ 40, stk. 2", "A20240005329", "2", 0⟩]
def expectedExtFaults_A20240005329_0 : List ParaFault := []
theorem ext_verified_A20240005329_0 : checkExtParaRefsTo DkLaw.D.A20240005329.law extRefs_A20240005329_0 = expectedExtFaults_A20240005329_0 := by decide +kernel

def extRefs_A20250125429_0 : List ExtParaRef := [⟨"§ 33", "A20250125429", "11", 0⟩, ⟨"§ 33", "A20250125429", "10", 0⟩]
def expectedExtFaults_A20250125429_0 : List ParaFault := [⟨"§ 33", "A20250125429 § 10", "repealed_para"⟩]
theorem ext_verified_A20250125429_0 : checkExtParaRefsTo DkLaw.D.A20250125429.law extRefs_A20250125429_0 = expectedExtFaults_A20250125429_0 := by decide +kernel

def extRefs_A20260028529_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20260028529", "14", 4⟩, ⟨"§ 23, stk. 3", "A20260028529", "42 a", 3⟩, ⟨"§ 27, stk. 4", "A20260028529", "10", 5⟩, ⟨"§ 30, stk. 1", "A20260028529", "22", 1⟩, ⟨"§ 35, stk. 1", "A20260028529", "21", 0⟩, ⟨"§ 35, stk. 1", "A20260028529", "24", 0⟩, ⟨"§ 35, stk. 1", "A20260028529", "22", 8⟩, ⟨"§ 35, stk. 1", "A20260028529", "23", 3⟩, ⟨"§ 42, stk. 1", "A20260028529", "23", 3⟩, ⟨"§ 42, stk. 3", "A20260028529", "23", 3⟩, ⟨"§ 46, stk. 1", "A20260028529", "23", 1⟩, ⟨"§ 47, stk. 4", "A20260028529", "36", 0⟩, ⟨"§ 52, stk. 3", "A20260028529", "21", 0⟩, ⟨"Indledning (hjemmel)", "A20260028529", "17", 5⟩, ⟨"Indledning (hjemmel)", "A20260028529", "19", 2⟩, ⟨"Indledning (hjemmel)", "A20260028529", "22", 1⟩, ⟨"Indledning (hjemmel)", "A20260028529", "23", 3⟩, ⟨"Indledning (hjemmel)", "A20260028529", "50", 1⟩, ⟨"Indledning (hjemmel)", "A20260028529", "50 c", 6⟩, ⟨"Indledning (hjemmel)", "A20260028529", "50 f", 2⟩]
def expectedExtFaults_A20260028529_0 : List ParaFault := [⟨"§ 35, stk. 1", "A20260028529 § 22, stk. 8", "stk_out_of_range"⟩, ⟨"§ 35, stk. 1", "A20260028529 § 23, stk. 3", "stk_out_of_range"⟩, ⟨"§ 42, stk. 1", "A20260028529 § 23, stk. 3", "stk_out_of_range"⟩, ⟨"§ 42, stk. 3", "A20260028529 § 23, stk. 3", "stk_out_of_range"⟩, ⟨"Indledning (hjemmel)", "A20260028529 § 23, stk. 3", "stk_out_of_range"⟩]
theorem ext_verified_A20260028529_0 : checkExtParaRefsTo DkLaw.D.A20260028529.law extRefs_A20260028529_0 = expectedExtFaults_A20260028529_0 := by decide +kernel

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 23, stk. 3", "A20260043229", "53", 1⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := []
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

def extRefs_B20250060205_0 : List ExtParaRef := [⟨"§ 29, stk. 2", "B20250060205", "25", 0⟩, ⟨"§ 29, stk. 2", "B20250060205", "30", 7⟩, ⟨"§ 29, stk. 2", "B20250060205", "30", 8⟩]
def expectedExtFaults_B20250060205_0 : List ParaFault := [⟨"§ 29, stk. 2", "B20250060205 § 30, stk. 8", "stk_out_of_range"⟩]
theorem ext_verified_B20250060205_0 : checkExtParaRefsTo DkLaw.D.B20250060205.law extRefs_B20250060205_0 = expectedExtFaults_B20250060205_0 := by decide +kernel

end DkLaw.C.B20090083405
