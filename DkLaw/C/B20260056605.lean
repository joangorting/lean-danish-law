import DkLaw.Basic
import DkLaw.D.A20240028029
import DkLaw.D.A20260020629
import DkLaw.D.A20260045329
import DkLaw.D.A20260068029
import DkLaw.D.A20260079329
import DkLaw.D.B20230121605

namespace DkLaw.C.B20260056605
open DkLaw

def extRefs_A20240028029_0 : List ExtParaRef := [⟨"§ 4, stk. 2", "A20240028029", "97 a", 0⟩, ⟨"§ 4, stk. 3", "A20240028029", "97 b", 0⟩, ⟨"§ 5, stk. 1", "A20240028029", "6", 0⟩, ⟨"§ 6, stk. 1", "A20240028029", "6", 0⟩, ⟨"§ 7, stk. 1", "A20240028029", "106", 0⟩, ⟨"§ 7, stk. 1", "A20240028029", "105 a", 0⟩, ⟨"§ 8, stk. 1", "A20240028029", "106", 0⟩, ⟨"§ 8, stk. 2", "A20240028029", "30", 0⟩, ⟨"§ 8, stk. 2", "A20240028029", "30 a", 0⟩, ⟨"§ 8, stk. 2", "A20240028029", "105 a", 0⟩, ⟨"§ 8, stk. 2", "A20240028029", "105 b", 0⟩, ⟨"§ 9, stk. 2", "A20240028029", "105 a", 0⟩, ⟨"§ 15", "A20240028029", "105 a", 0⟩, ⟨"§ 16", "A20240028029", "105 a", 0⟩]
def expectedExtFaults_A20240028029_0 : List ParaFault := [⟨"§ 7, stk. 1", "A20240028029 § 105 a", "missing_para"⟩, ⟨"§ 8, stk. 2", "A20240028029 § 105 a", "missing_para"⟩, ⟨"§ 8, stk. 2", "A20240028029 § 105 b", "missing_para"⟩, ⟨"§ 9, stk. 2", "A20240028029 § 105 a", "missing_para"⟩, ⟨"§ 15", "A20240028029 § 105 a", "missing_para"⟩, ⟨"§ 16", "A20240028029 § 105 a", "missing_para"⟩]
theorem ext_verified_A20240028029_0 : checkExtParaRefsTo DkLaw.D.A20240028029.law extRefs_A20240028029_0 = expectedExtFaults_A20240028029_0 := by decide +kernel

def extRefs_A20260020629_0 : List ExtParaRef := [⟨"§ 12", "A20260020629", "6", 1⟩, ⟨"§ 12", "A20260020629", "6", 2⟩, ⟨"§ 12", "A20260020629", "7", 0⟩, ⟨"§ 12", "A20260020629", "7 a", 0⟩, ⟨"§ 12", "A20260020629", "8", 0⟩, ⟨"§ 12", "A20260020629", "8 a", 0⟩, ⟨"§ 12", "A20260020629", "8 b", 0⟩, ⟨"§ 12", "A20260020629", "9", 1⟩, ⟨"§ 12", "A20260020629", "13", 0⟩, ⟨"§ 12", "A20260020629", "14", 1⟩, ⟨"§ 12", "A20260020629", "14", 2⟩, ⟨"§ 12", "A20260020629", "14 a", 0⟩, ⟨"§ 12", "A20260020629", "20", 0⟩, ⟨"§ 12", "A20260020629", "21", 1⟩, ⟨"§ 12", "A20260020629", "21", 2⟩, ⟨"§ 12", "A20260020629", "21 b", 1⟩, ⟨"§ 12", "A20260020629", "21 b", 2⟩, ⟨"§ 12", "A20260020629", "21 b", 3⟩, ⟨"§ 12", "A20260020629", "21 c", 1⟩, ⟨"§ 12", "A20260020629", "21 c", 2⟩, ⟨"§ 12", "A20260020629", "21 c", 3⟩, ⟨"§ 12", "A20260020629", "21 d", 0⟩, ⟨"§ 12", "A20260020629", "23 b", 1⟩, ⟨"§ 12", "A20260020629", "23 b", 2⟩, ⟨"§ 12", "A20260020629", "23 b", 3⟩, ⟨"§ 12", "A20260020629", "23 c", 1⟩, ⟨"§ 12", "A20260020629", "23 c", 2⟩]
def expectedExtFaults_A20260020629_0 : List ParaFault := []
theorem ext_verified_A20260020629_0 : checkExtParaRefsTo DkLaw.D.A20260020629.law extRefs_A20260020629_0 = expectedExtFaults_A20260020629_0 := by decide +kernel

def extRefs_A20260045329_0 : List ExtParaRef := [⟨"§ 7, stk. 1", "A20260045329", "20", 2⟩, ⟨"§ 8, stk. 1", "A20260045329", "16", 4⟩, ⟨"§ 8, stk. 2", "A20260045329", "20 d", 0⟩, ⟨"§ 8, stk. 2", "A20260045329", "16 a", 0⟩, ⟨"§ 15", "A20260045329", "20 d", 0⟩]
def expectedExtFaults_A20260045329_0 : List ParaFault := []
theorem ext_verified_A20260045329_0 : checkExtParaRefsTo DkLaw.D.A20260045329.law extRefs_A20260045329_0 = expectedExtFaults_A20260045329_0 := by decide +kernel

def extRefs_A20260068029_0 : List ExtParaRef := [⟨"§ 18, stk. 1", "A20260068029", "11", 0⟩]
def expectedExtFaults_A20260068029_0 : List ParaFault := []
theorem ext_verified_A20260068029_0 : checkExtParaRefsTo DkLaw.D.A20260068029.law extRefs_A20260068029_0 = expectedExtFaults_A20260068029_0 := by decide +kernel

def extRefs_A20260079329_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260079329", "11", 0⟩, ⟨"§ 2", "A20260079329", "13", 11⟩, ⟨"§ 4, stk. 1", "A20260079329", "11", 0⟩, ⟨"§ 4, stk. 3", "A20260079329", "13", 0⟩, ⟨"§ 7, stk. 2", "A20260079329", "35", 8⟩, ⟨"§ 11, stk. 1", "A20260079329", "13", 7⟩, ⟨"§ 11, stk. 1", "A20260079329", "13", 8⟩, ⟨"§ 11, stk. 5", "A20260079329", "13", 8⟩, ⟨"Indledning (hjemmel)", "A20260079329", "13", 14⟩, ⟨"Indledning (hjemmel)", "A20260079329", "13 c", 0⟩, ⟨"Indledning (hjemmel)", "A20260079329", "44", 0⟩]
def expectedExtFaults_A20260079329_0 : List ParaFault := []
theorem ext_verified_A20260079329_0 : checkExtParaRefsTo DkLaw.D.A20260079329.law extRefs_A20260079329_0 = expectedExtFaults_A20260079329_0 := by decide +kernel

def extRefs_B20230121605_0 : List ExtParaRef := [⟨"§ 9, stk. 1", "B20230121605", "48", 0⟩]
def expectedExtFaults_B20230121605_0 : List ParaFault := []
theorem ext_verified_B20230121605_0 : checkExtParaRefsTo DkLaw.D.B20230121605.law extRefs_B20230121605_0 = expectedExtFaults_B20230121605_0 := by decide +kernel

end DkLaw.C.B20260056605
