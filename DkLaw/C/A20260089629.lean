import DkLaw.Basic
import DkLaw.D.A20210112229
import DkLaw.D.A20230033929
import DkLaw.D.A20230068229
import DkLaw.D.A20240028929
import DkLaw.D.A20240100829
import DkLaw.D.A20250011629
import DkLaw.D.A20250103129
import DkLaw.D.A20250129429
import DkLaw.D.A20250129829
import DkLaw.D.A20260005629
import DkLaw.D.A20260024229
import DkLaw.D.A20260064129
import DkLaw.D.A20260064229
import DkLaw.D.A20260068029

namespace DkLaw.C.A20260089629
open DkLaw

def extRefs_A20210112229_0 : List ExtParaRef := [⟨"§ 18, stk. 1", "A20210112229", "5", 0⟩, ⟨"§ 27 d, stk. 3", "A20210112229", "5", 0⟩, ⟨"§ 99 a, stk. 1", "A20210112229", "50", 0⟩, ⟨"§ 110", "A20210112229", "50", 0⟩, ⟨"§ 111", "A20210112229", "50", 0⟩]
def expectedExtFaults_A20210112229_0 : List ParaFault := []
theorem ext_verified_A20210112229_0 : checkExtParaRefsTo DkLaw.D.A20210112229.law extRefs_A20210112229_0 = expectedExtFaults_A20210112229_0 := by decide +kernel

def extRefs_A20230033929_0 : List ExtParaRef := [⟨"§ 148", "A20230033929", "81", 0⟩, ⟨"§ 150, stk. 1", "A20230033929", "81", 0⟩, ⟨"§ 151", "A20230033929", "81", 0⟩, ⟨"§ 202 a, stk. 1", "A20230033929", "43 b", 1⟩, ⟨"§ 202 b, stk. 1", "A20230033929", "43 b", 2⟩]
def expectedExtFaults_A20230033929_0 : List ParaFault := []
theorem ext_verified_A20230033929_0 : checkExtParaRefsTo DkLaw.D.A20230033929.law extRefs_A20230033929_0 = expectedExtFaults_A20230033929_0 := by decide +kernel

def extRefs_A20230068229_0 : List ExtParaRef := [⟨"§ 202 a, stk. 2", "A20230068229", "2 b", 1⟩, ⟨"§ 202 a, stk. 2", "A20230068229", "5 b", 5⟩, ⟨"§ 202 a, stk. 3", "A20230068229", "5 b", 5⟩, ⟨"§ 202 a, stk. 4", "A20230068229", "2 b", 2⟩]
def expectedExtFaults_A20230068229_0 : List ParaFault := []
theorem ext_verified_A20230068229_0 : checkExtParaRefsTo DkLaw.D.A20230068229.law extRefs_A20230068229_0 = expectedExtFaults_A20230068229_0 := by decide +kernel

def extRefs_A20240028929_0 : List ExtParaRef := [⟨"§ 48 e, stk. 2", "A20240028929", "10", 1⟩, ⟨"§ 48 e, stk. 2", "A20240028929", "42 d", 0⟩, ⟨"§ 48 e, stk. 2", "A20240028929", "46", 0⟩, ⟨"§ 48 e, stk. 2", "A20240028929", "48 d", 0⟩, ⟨"§ 196, stk. 3", "A20240028929", "22", 0⟩, ⟨"§ 196, stk. 3", "A20240028929", "22", 5⟩]
def expectedExtFaults_A20240028929_0 : List ParaFault := [⟨"§ 48 e, stk. 2", "A20240028929 § 42 d", "missing_para"⟩, ⟨"§ 48 e, stk. 2", "A20240028929 § 48 d", "missing_para"⟩]
theorem ext_verified_A20240028929_0 : checkExtParaRefsTo DkLaw.D.A20240028929.law extRefs_A20240028929_0 = expectedExtFaults_A20240028929_0 := by decide +kernel

def extRefs_A20240100829_0 : List ExtParaRef := [⟨"§ 6 a, stk. 1", "A20240100829", "3", 4⟩, ⟨"§ 6 a, stk. 2", "A20240100829", "3", 4⟩, ⟨"§ 24, stk. 3", "A20240100829", "42", 0⟩, ⟨"§ 57 f", "A20240100829", "48", 1⟩, ⟨"§ 57 k, stk. 1", "A20240100829", "48", 1⟩]
def expectedExtFaults_A20240100829_0 : List ParaFault := []
theorem ext_verified_A20240100829_0 : checkExtParaRefsTo DkLaw.D.A20240100829.law extRefs_A20240100829_0 = expectedExtFaults_A20240100829_0 := by decide +kernel

def extRefs_A20250011629_0 : List ExtParaRef := [⟨"§ 118 d, stk. 1", "A20250011629", "15", 0⟩]
def expectedExtFaults_A20250011629_0 : List ParaFault := []
theorem ext_verified_A20250011629_0 : checkExtParaRefsTo DkLaw.D.A20250011629.law extRefs_A20250011629_0 = expectedExtFaults_A20250011629_0 := by decide +kernel

def extRefs_A20250103129_0 : List ExtParaRef := [⟨"§ 118 c, stk. 3", "A20250103129", "13", 1⟩]
def expectedExtFaults_A20250103129_0 : List ParaFault := []
theorem ext_verified_A20250103129_0 : checkExtParaRefsTo DkLaw.D.A20250103129.law extRefs_A20250103129_0 = expectedExtFaults_A20250103129_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 94, stk. 1", "A20250129429", "210", 0⟩, ⟨"§ 94, stk. 1", "A20250129429", "216", 0⟩, ⟨"§ 94, stk. 1", "A20250129429", "218", 0⟩, ⟨"§ 94, stk. 1", "A20250129429", "220", 0⟩, ⟨"§ 94, stk. 1", "A20250129429", "222", 0⟩, ⟨"§ 94, stk. 1", "A20250129429", "224", 0⟩, ⟨"§ 108, stk. 3", "A20250129429", "68", 0⟩, ⟨"§ 108, stk. 3", "A20250129429", "70", 0⟩, ⟨"§ 223 b, stk. 2", "A20250129429", "114", 0⟩, ⟨"§ 223 b, stk. 2", "A20250129429", "114 a", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 186, stk. 2", "A20250129829", "910", 0⟩, ⟨"§ 223 b, stk. 2", "A20250129829", "804", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20260005629_0 : List ExtParaRef := [⟨"§ 205 e, stk. 2", "A20260005629", "5", 3⟩]
def expectedExtFaults_A20260005629_0 : List ParaFault := []
theorem ext_verified_A20260005629_0 : checkExtParaRefsTo DkLaw.D.A20260005629.law extRefs_A20260005629_0 = expectedExtFaults_A20260005629_0 := by decide +kernel

def extRefs_A20260024229_0 : List ExtParaRef := [⟨"§ 141, stk. 6", "A20260024229", "5", 0⟩]
def expectedExtFaults_A20260024229_0 : List ParaFault := []
theorem ext_verified_A20260024229_0 : checkExtParaRefsTo DkLaw.D.A20260024229.law extRefs_A20260024229_0 = expectedExtFaults_A20260024229_0 := by decide +kernel

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 88 a, stk. 1", "A20260064129", "95", 1⟩, ⟨"§ 88 a, stk. 1", "A20260064129", "95", 2⟩, ⟨"§ 88 a, stk. 1", "A20260064129", "96", 0⟩, ⟨"§ 88 a, stk. 1", "A20260064129", "95", 4⟩, ⟨"§ 88 a, stk. 1", "A20260064129", "96", 2⟩, ⟨"§ 88 a, stk. 1", "A20260064129", "95", 3⟩, ⟨"§ 88 a, stk. 2", "A20260064129", "95", 1⟩, ⟨"§ 88 a, stk. 2", "A20260064129", "95", 2⟩, ⟨"§ 88 a, stk. 2", "A20260064129", "96", 0⟩, ⟨"§ 88 a, stk. 2", "A20260064129", "95", 3⟩, ⟨"§ 88 a, stk. 3", "A20260064129", "95", 3⟩, ⟨"§ 88 b", "A20260064129", "83", 0⟩, ⟨"§ 88 b", "A20260064129", "84", 1⟩, ⟨"§ 88 b", "A20260064129", "85", 0⟩, ⟨"§ 88 b", "A20260064129", "97", 0⟩, ⟨"§ 88 b", "A20260064129", "118", 0⟩, ⟨"§ 134 a, stk. 1", "A20260064129", "104", 0⟩, ⟨"§ 134 a, stk. 1", "A20260064129", "110", 0⟩, ⟨"§ 205 d, stk. 1", "A20260064129", "83", 0⟩, ⟨"§ 205 d, stk. 1", "A20260064129", "85", 0⟩, ⟨"§ 205 d, stk. 1", "A20260064129", "95", 0⟩, ⟨"§ 205 d, stk. 1", "A20260064129", "96", 0⟩, ⟨"§ 240 a, stk. 1", "A20260064129", "83", 0⟩, ⟨"§ 240 a, stk. 1", "A20260064129", "84", 1⟩, ⟨"§ 240 a, stk. 1", "A20260064129", "85", 0⟩, ⟨"§ 240 a, stk. 1", "A20260064129", "95", 0⟩, ⟨"§ 240 a, stk. 1", "A20260064129", "96", 0⟩, ⟨"§ 240 a, stk. 1", "A20260064129", "97", 0⟩, ⟨"§ 240 a, stk. 1", "A20260064129", "118", 0⟩, ⟨"§ 240 a, stk. 2", "A20260064129", "83", 0⟩, ⟨"§ 240 a, stk. 2", "A20260064129", "84", 1⟩, ⟨"§ 240 a, stk. 2", "A20260064129", "85", 0⟩, ⟨"§ 240 a, stk. 2", "A20260064129", "95", 0⟩, ⟨"§ 240 a, stk. 2", "A20260064129", "96", 0⟩, ⟨"§ 240 a, stk. 2", "A20260064129", "97", 0⟩, ⟨"§ 240 a, stk. 2", "A20260064129", "118", 0⟩, ⟨"§ 240 a, stk. 3", "A20260064129", "83", 0⟩, ⟨"§ 240 a, stk. 3", "A20260064129", "85", 0⟩, ⟨"§ 240 a, stk. 3", "A20260064129", "95", 0⟩, ⟨"§ 240 a, stk. 3", "A20260064129", "96", 0⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := []
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

def extRefs_A20260064229_0 : List ExtParaRef := [⟨"§ 88 b", "A20260064229", "87", 0⟩, ⟨"§ 88 b", "A20260064229", "90", 0⟩, ⟨"§ 205 d, stk. 1", "A20260064229", "90", 0⟩, ⟨"§ 240 a, stk. 1", "A20260064229", "87", 0⟩, ⟨"§ 240 a, stk. 1", "A20260064229", "90", 0⟩, ⟨"§ 240 a, stk. 2", "A20260064229", "87", 0⟩, ⟨"§ 240 a, stk. 2", "A20260064229", "90", 0⟩, ⟨"§ 240 a, stk. 3", "A20260064229", "90", 0⟩]
def expectedExtFaults_A20260064229_0 : List ParaFault := []
theorem ext_verified_A20260064229_0 : checkExtParaRefsTo DkLaw.D.A20260064229.law extRefs_A20260064229_0 = expectedExtFaults_A20260064229_0 := by decide +kernel

def extRefs_A20260068029_0 : List ExtParaRef := [⟨"§ 238, stk. 6", "A20260068029", "9 a", 1⟩, ⟨"§ 238, stk. 6", "A20260068029", "9 a", 4⟩, ⟨"§ 238, stk. 6", "A20260068029", "9 a", 6⟩, ⟨"§ 238, stk. 6", "A20260068029", "9 c", 2⟩, ⟨"§ 238, stk. 6", "A20260068029", "9 c", 4⟩, ⟨"§ 238, stk. 6", "A20260068029", "9 c", 5⟩, ⟨"§ 238, stk. 6", "A20260068029", "9 c", 6⟩, ⟨"§ 238, stk. 6", "A20260068029", "9 c", 12⟩, ⟨"§ 247 a, stk. 2", "A20260068029", "9 a", 4⟩]
def expectedExtFaults_A20260068029_0 : List ParaFault := []
theorem ext_verified_A20260068029_0 : checkExtParaRefsTo DkLaw.D.A20260068029.law extRefs_A20260068029_0 = expectedExtFaults_A20260068029_0 := by decide +kernel

end DkLaw.C.A20260089629
