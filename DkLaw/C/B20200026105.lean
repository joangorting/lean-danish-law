import DkLaw.Basic
import DkLaw.D.A20050143230
import DkLaw.D.A20140006929
import DkLaw.D.A20140007129
import DkLaw.D.A20200038929
import DkLaw.D.A20200039029
import DkLaw.D.A20220022129
import DkLaw.D.A20230034629
import DkLaw.D.A20240015229
import DkLaw.D.A20240033529
import DkLaw.D.A20250100129

namespace DkLaw.C.B20200026105
open DkLaw

def extRefs_A20050143230_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20050143230", "6", 0⟩]
def expectedExtFaults_A20050143230_0 : List ParaFault := []
theorem ext_verified_A20050143230_0 : checkExtParaRefsTo DkLaw.D.A20050143230.law extRefs_A20050143230_0 = expectedExtFaults_A20050143230_0 := by decide +kernel

def extRefs_A20140006929_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20140006929", "22", 0⟩]
def expectedExtFaults_A20140006929_0 : List ParaFault := []
theorem ext_verified_A20140006929_0 : checkExtParaRefsTo DkLaw.D.A20140006929.law extRefs_A20140006929_0 = expectedExtFaults_A20140006929_0 := by decide +kernel

def extRefs_A20140007129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20140007129", "10 a", 0⟩]
def expectedExtFaults_A20140007129_0 : List ParaFault := []
theorem ext_verified_A20140007129_0 : checkExtParaRefsTo DkLaw.D.A20140007129.law extRefs_A20140007129_0 = expectedExtFaults_A20140007129_0 := by decide +kernel

def extRefs_A20200038929_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20200038929", "8", 0⟩]
def expectedExtFaults_A20200038929_0 : List ParaFault := []
theorem ext_verified_A20200038929_0 : checkExtParaRefsTo DkLaw.D.A20200038929.law extRefs_A20200038929_0 = expectedExtFaults_A20200038929_0 := by decide +kernel

def extRefs_A20200039029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20200039029", "12", 0⟩]
def expectedExtFaults_A20200039029_0 : List ParaFault := []
theorem ext_verified_A20200039029_0 : checkExtParaRefsTo DkLaw.D.A20200039029.law extRefs_A20200039029_0 = expectedExtFaults_A20200039029_0 := by decide +kernel

def extRefs_A20220022129_0 : List ExtParaRef := [⟨"§ 2", "A20220022129", "21", 1⟩, ⟨"§ 2", "A20220022129", "21", 5⟩, ⟨"§ 2", "A20220022129", "21", 7⟩, ⟨"§ 2", "A20220022129", "26", 0⟩, ⟨"§ 7, stk. 2", "A20220022129", "16", 4⟩, ⟨"Indledning (hjemmel)", "A20220022129", "17", 9⟩, ⟨"Indledning (hjemmel)", "A20220022129", "21", 2⟩]
def expectedExtFaults_A20220022129_0 : List ParaFault := []
theorem ext_verified_A20220022129_0 : checkExtParaRefsTo DkLaw.D.A20220022129.law extRefs_A20220022129_0 = expectedExtFaults_A20220022129_0 := by decide +kernel

def extRefs_A20230034629_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20230034629", "5", 2⟩, ⟨"§ 1, stk. 2", "A20230034629", "10", 0⟩, ⟨"§ 1, stk. 2", "A20230034629", "26 a", 0⟩, ⟨"§ 1, stk. 2", "A20230034629", "26 b", 0⟩, ⟨"§ 12, stk. 2", "A20230034629", "33 a", 2⟩, ⟨"Indledning (hjemmel)", "A20230034629", "33 a", 0⟩]
def expectedExtFaults_A20230034629_0 : List ParaFault := []
theorem ext_verified_A20230034629_0 : checkExtParaRefsTo DkLaw.D.A20230034629.law extRefs_A20230034629_0 = expectedExtFaults_A20230034629_0 := by decide +kernel

def extRefs_A20240015229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240015229", "3", 1⟩, ⟨"Indledning (hjemmel)", "A20240015229", "3", 2⟩]
def expectedExtFaults_A20240015229_0 : List ParaFault := []
theorem ext_verified_A20240015229_0 : checkExtParaRefsTo DkLaw.D.A20240015229.law extRefs_A20240015229_0 = expectedExtFaults_A20240015229_0 := by decide +kernel

def extRefs_A20240033529_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240033529", "75 a", 0⟩]
def expectedExtFaults_A20240033529_0 : List ParaFault := []
theorem ext_verified_A20240033529_0 : checkExtParaRefsTo DkLaw.D.A20240033529.law extRefs_A20240033529_0 = expectedExtFaults_A20240033529_0 := by decide +kernel

def extRefs_A20250100129_0 : List ExtParaRef := [⟨"§ 6, stk. 4", "A20250100129", "4", 2⟩, ⟨"§ 6, stk. 4", "A20250100129", "5", 0⟩, ⟨"§ 6, stk. 4", "A20250100129", "6", 3⟩, ⟨"§ 6, stk. 4", "A20250100129", "9", 2⟩, ⟨"§ 6, stk. 4", "A20250100129", "9", 3⟩, ⟨"§ 6, stk. 4", "A20250100129", "10", 2⟩, ⟨"§ 6, stk. 4", "A20250100129", "10", 3⟩, ⟨"§ 6, stk. 4", "A20250100129", "12", 0⟩, ⟨"§ 6, stk. 4", "A20250100129", "15", 1⟩, ⟨"§ 6, stk. 4", "A20250100129", "18", 2⟩, ⟨"§ 6, stk. 4", "A20250100129", "16", 0⟩, ⟨"§ 6, stk. 5", "A20250100129", "15", 2⟩, ⟨"Indledning (hjemmel)", "A20250100129", "26", 2⟩]
def expectedExtFaults_A20250100129_0 : List ParaFault := []
theorem ext_verified_A20250100129_0 : checkExtParaRefsTo DkLaw.D.A20250100129.law extRefs_A20250100129_0 = expectedExtFaults_A20250100129_0 := by decide +kernel

end DkLaw.C.B20200026105
