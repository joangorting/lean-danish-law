import DkLaw.Basic
import DkLaw.D.A20240025429
import DkLaw.D.A20260001329
import DkLaw.D.A20260045329
import DkLaw.D.A20260064129
import DkLaw.D.A20260064229
import DkLaw.D.A20260068029
import DkLaw.D.A20260089629

namespace DkLaw.C.A20240078929
open DkLaw

def extRefs_A20240025429_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20240025429", "3", 2⟩, ⟨"§ 1, stk. 2", "A20240025429", "3", 3⟩, ⟨"§ 1, stk. 2", "A20240025429", "3", 4⟩, ⟨"§ 12", "A20240025429", "5", 0⟩]
def expectedExtFaults_A20240025429_0 : List ParaFault := []
theorem ext_verified_A20240025429_0 : checkExtParaRefsTo DkLaw.D.A20240025429.law extRefs_A20240025429_0 = expectedExtFaults_A20240025429_0 := by decide +kernel

def extRefs_A20260001329_0 : List ExtParaRef := [⟨"§ 14", "A20260001329", "60", 0⟩]
def expectedExtFaults_A20260001329_0 : List ParaFault := []
theorem ext_verified_A20260001329_0 : checkExtParaRefsTo DkLaw.D.A20260001329.law extRefs_A20260001329_0 = expectedExtFaults_A20260001329_0 := by decide +kernel

def extRefs_A20260045329_0 : List ExtParaRef := [⟨"§ 13", "A20260045329", "5", 2⟩, ⟨"§ 13", "A20260045329", "1", 2⟩]
def expectedExtFaults_A20260045329_0 : List ParaFault := []
theorem ext_verified_A20260045329_0 : checkExtParaRefsTo DkLaw.D.A20260045329.law extRefs_A20260045329_0 = expectedExtFaults_A20260045329_0 := by decide +kernel

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20260064129", "85", 0⟩, ⟨"§ 1, stk. 2", "A20260064129", "86", 0⟩, ⟨"§ 1, stk. 2", "A20260064129", "10", 4⟩, ⟨"§ 1, stk. 2", "A20260064129", "12", 0⟩, ⟨"§ 1, stk. 2", "A20260064129", "97", 0⟩, ⟨"§ 1, stk. 2", "A20260064129", "98", 0⟩, ⟨"§ 1, stk. 2", "A20260064129", "100", 0⟩, ⟨"§ 1, stk. 2", "A20260064129", "104", 0⟩, ⟨"§ 1, stk. 2", "A20260064129", "107", 0⟩, ⟨"§ 1, stk. 2", "A20260064129", "110", 0⟩, ⟨"§ 1, stk. 2", "A20260064129", "112", 0⟩, ⟨"§ 1, stk. 2", "A20260064129", "114", 0⟩, ⟨"§ 1, stk. 2", "A20260064129", "116", 0⟩, ⟨"§ 1, stk. 2", "A20260064129", "123", 0⟩, ⟨"§ 1, stk. 2", "A20260064129", "136 f", 0⟩, ⟨"§ 1, stk. 2", "A20260064129", "141", 0⟩, ⟨"§ 1, stk. 2", "A20260064129", "142", 0⟩, ⟨"§ 1, stk. 2", "A20260064129", "148 a", 0⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := []
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

def extRefs_A20260064229_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20260064229", "90", 0⟩, ⟨"§ 1, stk. 2", "A20260064229", "31", 0⟩, ⟨"§ 1, stk. 2", "A20260064229", "81", 1⟩, ⟨"§ 1, stk. 2", "A20260064229", "83", 0⟩, ⟨"§ 1, stk. 2", "A20260064229", "84", 0⟩, ⟨"§ 1, stk. 2", "A20260064229", "86", 0⟩, ⟨"§ 1, stk. 2", "A20260064229", "87", 0⟩, ⟨"§ 1, stk. 2", "A20260064229", "89", 0⟩]
def expectedExtFaults_A20260064229_0 : List ParaFault := []
theorem ext_verified_A20260064229_0 : checkExtParaRefsTo DkLaw.D.A20260064229.law extRefs_A20260064229_0 = expectedExtFaults_A20260064229_0 := by decide +kernel

def extRefs_A20260068029_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20260068029", "16", 1⟩]
def expectedExtFaults_A20260068029_0 : List ParaFault := []
theorem ext_verified_A20260068029_0 : checkExtParaRefsTo DkLaw.D.A20260068029.law extRefs_A20260068029_0 = expectedExtFaults_A20260068029_0 := by decide +kernel

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20260089629", "140", 0⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.A20240078929
