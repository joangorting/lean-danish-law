import DkLaw.Basic
import DkLaw.D.A20240028029
import DkLaw.D.A20260020629
import DkLaw.D.A20260045329
import DkLaw.D.A20260068029
import DkLaw.D.A20260079329
import DkLaw.D.B20230121605

namespace DkLaw.C.B20260056205
open DkLaw

def extRefs_A20240028029_0 : List ExtParaRef := [⟨"§ 4, stk. 2", "A20240028029", "97 a", 0⟩, ⟨"§ 4, stk. 3", "A20240028029", "97 b", 0⟩, ⟨"§ 10, stk. 1", "A20240028029", "106", 0⟩, ⟨"§ 10, stk. 1", "A20240028029", "105 a", 0⟩, ⟨"§ 12, stk. 1", "A20240028029", "106", 0⟩, ⟨"§ 12, stk. 2", "A20240028029", "30", 0⟩, ⟨"§ 12, stk. 2", "A20240028029", "30 a", 0⟩, ⟨"§ 12, stk. 2", "A20240028029", "105 a", 0⟩, ⟨"§ 12, stk. 2", "A20240028029", "105 b", 0⟩, ⟨"§ 13, stk. 2", "A20240028029", "105 a", 0⟩, ⟨"§ 19", "A20240028029", "105 a", 0⟩, ⟨"§ 20", "A20240028029", "105 a", 0⟩]
def expectedExtFaults_A20240028029_0 : List ParaFault := [⟨"§ 10, stk. 1", "A20240028029 § 105 a", "missing_para"⟩, ⟨"§ 12, stk. 2", "A20240028029 § 105 a", "missing_para"⟩, ⟨"§ 12, stk. 2", "A20240028029 § 105 b", "missing_para"⟩, ⟨"§ 13, stk. 2", "A20240028029 § 105 a", "missing_para"⟩, ⟨"§ 19", "A20240028029 § 105 a", "missing_para"⟩, ⟨"§ 20", "A20240028029 § 105 a", "missing_para"⟩]
theorem ext_verified_A20240028029_0 : checkExtParaRefsTo DkLaw.D.A20240028029.law extRefs_A20240028029_0 = expectedExtFaults_A20240028029_0 := by decide +kernel

def extRefs_A20260020629_0 : List ExtParaRef := [⟨"§ 17", "A20260020629", "6", 1⟩, ⟨"§ 17", "A20260020629", "6", 2⟩, ⟨"§ 17", "A20260020629", "7", 0⟩, ⟨"§ 17", "A20260020629", "7 a", 0⟩, ⟨"§ 17", "A20260020629", "8", 0⟩, ⟨"§ 17", "A20260020629", "8 a", 0⟩, ⟨"§ 17", "A20260020629", "8 b", 0⟩, ⟨"§ 17", "A20260020629", "9", 1⟩, ⟨"§ 17", "A20260020629", "13", 0⟩, ⟨"§ 17", "A20260020629", "14", 1⟩, ⟨"§ 17", "A20260020629", "14", 2⟩, ⟨"§ 17", "A20260020629", "14 a", 0⟩, ⟨"§ 17", "A20260020629", "20", 0⟩, ⟨"§ 17", "A20260020629", "21", 1⟩, ⟨"§ 17", "A20260020629", "21", 2⟩, ⟨"§ 17", "A20260020629", "21 b", 1⟩, ⟨"§ 17", "A20260020629", "21 b", 2⟩, ⟨"§ 17", "A20260020629", "21 b", 3⟩, ⟨"§ 17", "A20260020629", "21 c", 1⟩, ⟨"§ 17", "A20260020629", "21 c", 2⟩, ⟨"§ 17", "A20260020629", "21 c", 3⟩, ⟨"§ 17", "A20260020629", "21 d", 0⟩, ⟨"§ 17", "A20260020629", "23 b", 1⟩, ⟨"§ 17", "A20260020629", "23 b", 2⟩, ⟨"§ 17", "A20260020629", "23 b", 3⟩, ⟨"§ 17", "A20260020629", "23 c", 1⟩, ⟨"§ 17", "A20260020629", "23 c", 2⟩]
def expectedExtFaults_A20260020629_0 : List ParaFault := []
theorem ext_verified_A20260020629_0 : checkExtParaRefsTo DkLaw.D.A20260020629.law extRefs_A20260020629_0 = expectedExtFaults_A20260020629_0 := by decide +kernel

def extRefs_A20260045329_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20260045329", "26 a", 2⟩, ⟨"§ 6, stk. 3", "A20260045329", "26 b", 11⟩, ⟨"§ 10, stk. 1", "A20260045329", "20", 2⟩, ⟨"§ 10, stk. 1", "A20260045329", "20 d", 0⟩, ⟨"§ 11, stk. 5", "A20260045329", "26 a", 4⟩, ⟨"§ 11, stk. 5", "A20260045329", "26", 3⟩, ⟨"§ 12, stk. 1", "A20260045329", "16", 4⟩, ⟨"§ 12, stk. 2", "A20260045329", "20 d", 0⟩, ⟨"§ 12, stk. 2", "A20260045329", "16 a", 0⟩, ⟨"§ 19", "A20260045329", "20 d", 4⟩]
def expectedExtFaults_A20260045329_0 : List ParaFault := []
theorem ext_verified_A20260045329_0 : checkExtParaRefsTo DkLaw.D.A20260045329.law extRefs_A20260045329_0 = expectedExtFaults_A20260045329_0 := by decide +kernel

def extRefs_A20260068029_0 : List ExtParaRef := [⟨"§ 22, stk. 1", "A20260068029", "11", 0⟩]
def expectedExtFaults_A20260068029_0 : List ParaFault := []
theorem ext_verified_A20260068029_0 : checkExtParaRefsTo DkLaw.D.A20260068029.law extRefs_A20260068029_0 = expectedExtFaults_A20260068029_0 := by decide +kernel

def extRefs_A20260079329_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260079329", "11", 0⟩, ⟨"§ 2, stk. 1", "A20260079329", "13", 11⟩, ⟨"§ 2, stk. 2", "A20260079329", "11", 0⟩, ⟨"§ 4, stk. 1", "A20260079329", "11", 0⟩, ⟨"§ 4, stk. 3", "A20260079329", "13", 0⟩, ⟨"§ 4, stk. 3", "A20260079329", "13 a", 0⟩, ⟨"§ 10, stk. 2", "A20260079329", "35", 8⟩, ⟨"§ 15, stk. 5", "A20260079329", "16", 0⟩, ⟨"§ 15, stk. 5", "A20260079329", "20", 0⟩, ⟨"§ 16, stk. 1", "A20260079329", "13", 7⟩, ⟨"Indledning (hjemmel)", "A20260079329", "13", 14⟩, ⟨"Indledning (hjemmel)", "A20260079329", "13 a", 4⟩, ⟨"Indledning (hjemmel)", "A20260079329", "13 c", 0⟩, ⟨"Indledning (hjemmel)", "A20260079329", "44", 0⟩]
def expectedExtFaults_A20260079329_0 : List ParaFault := []
theorem ext_verified_A20260079329_0 : checkExtParaRefsTo DkLaw.D.A20260079329.law extRefs_A20260079329_0 = expectedExtFaults_A20260079329_0 := by decide +kernel

def extRefs_B20230121605_0 : List ExtParaRef := [⟨"§ 13, stk. 1", "B20230121605", "48", 0⟩]
def expectedExtFaults_B20230121605_0 : List ParaFault := []
theorem ext_verified_B20230121605_0 : checkExtParaRefsTo DkLaw.D.B20230121605.law extRefs_B20230121605_0 = expectedExtFaults_B20230121605_0 := by decide +kernel

end DkLaw.C.B20260056205
