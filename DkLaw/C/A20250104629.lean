import DkLaw.Basic
import DkLaw.D.A20120010129
import DkLaw.D.A20140045929
import DkLaw.D.A20210272929
import DkLaw.D.A20240165130
import DkLaw.D.A20250103129
import DkLaw.D.A20250105429
import DkLaw.D.A20260038129
import DkLaw.D.A20260042029
import DkLaw.D.A20260044029
import DkLaw.D.A20260064129
import DkLaw.D.A20260064229
import DkLaw.D.A20260097629

namespace DkLaw.C.A20250104629
open DkLaw

def extRefs_A20120010129_0 : List ExtParaRef := [⟨"§ 25, stk. 3", "A20120010129", "3", 0⟩]
def expectedExtFaults_A20120010129_0 : List ParaFault := []
theorem ext_verified_A20120010129_0 : checkExtParaRefsTo DkLaw.D.A20120010129.law extRefs_A20120010129_0 = expectedExtFaults_A20120010129_0 := by decide +kernel

def extRefs_A20140045929_0 : List ExtParaRef := [⟨"§ 21, stk. 2", "A20140045929", "5", 0⟩, ⟨"§ 21 f, stk. 2", "A20140045929", "5", 0⟩]
def expectedExtFaults_A20140045929_0 : List ParaFault := []
theorem ext_verified_A20140045929_0 : checkExtParaRefsTo DkLaw.D.A20140045929.law extRefs_A20140045929_0 = expectedExtFaults_A20140045929_0 := by decide +kernel

def extRefs_A20210272929_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20210272929", "2 a", 0⟩]
def expectedExtFaults_A20210272929_0 : List ParaFault := []
theorem ext_verified_A20210272929_0 : checkExtParaRefsTo DkLaw.D.A20210272929.law extRefs_A20210272929_0 = expectedExtFaults_A20210272929_0 := by decide +kernel

def extRefs_A20240165130_0 : List ExtParaRef := [⟨"§ 21 i, stk. 1", "A20240165130", "10", 0⟩, ⟨"§ 21 i, stk. 1", "A20240165130", "13", 0⟩, ⟨"§ 21 i, stk. 1", "A20240165130", "14", 0⟩]
def expectedExtFaults_A20240165130_0 : List ParaFault := []
theorem ext_verified_A20240165130_0 : checkExtParaRefsTo DkLaw.D.A20240165130.law extRefs_A20240165130_0 = expectedExtFaults_A20240165130_0 := by decide +kernel

def extRefs_A20250103129_0 : List ExtParaRef := [⟨"§ 21 k", "A20250103129", "1", 3⟩, ⟨"§ 21 k", "A20250103129", "21 a", 2⟩]
def expectedExtFaults_A20250103129_0 : List ParaFault := [⟨"§ 21 k", "A20250103129 § 1", "repealed_para"⟩, ⟨"§ 21 k", "A20250103129 § 21 a", "missing_para"⟩]
theorem ext_verified_A20250103129_0 : checkExtParaRefsTo DkLaw.D.A20250103129.law extRefs_A20250103129_0 = expectedExtFaults_A20250103129_0 := by decide +kernel

def extRefs_A20250105429_0 : List ExtParaRef := [⟨"§ 26 a, stk. 3", "A20250105429", "7", 0⟩]
def expectedExtFaults_A20250105429_0 : List ParaFault := []
theorem ext_verified_A20250105429_0 : checkExtParaRefsTo DkLaw.D.A20250105429.law extRefs_A20250105429_0 = expectedExtFaults_A20250105429_0 := by decide +kernel

def extRefs_A20260038129_0 : List ExtParaRef := [⟨"§ 4, stk. 2", "A20260038129", "66 y", 1⟩, ⟨"§ 5, stk. 2", "A20260038129", "24", 2⟩, ⟨"§ 5, stk. 2", "A20260038129", "33 a", 0⟩, ⟨"§ 5 a, stk. 1", "A20260038129", "49", 3⟩, ⟨"§ 5 a, stk. 2", "A20260038129", "49", 3⟩, ⟨"§ 9, stk. 1", "A20260038129", "5 c", 2⟩, ⟨"§ 11, stk. 1", "A20260038129", "5 c", 2⟩, ⟨"§ 12 b, stk. 2", "A20260038129", "67 a", 3⟩, ⟨"§ 12 d, stk. 1", "A20260038129", "66 k", 1⟩, ⟨"§ 13, stk. 1", "A20260038129", "67 a", 3⟩, ⟨"§ 13, stk. 1", "A20260038129", "66 t", 2⟩, ⟨"§ 13, stk. 2", "A20260038129", "66 k", 1⟩, ⟨"§ 17 b", "A20260038129", "19", 2⟩, ⟨"§ 17 b", "A20260038129", "19", 3⟩, ⟨"§ 21 b, stk. 2", "A20260038129", "31", 0⟩, ⟨"§ 22, stk. 3", "A20260038129", "66 t", 2⟩]
def expectedExtFaults_A20260038129_0 : List ParaFault := []
theorem ext_verified_A20260038129_0 : checkExtParaRefsTo DkLaw.D.A20260038129.law extRefs_A20260038129_0 = expectedExtFaults_A20260038129_0 := by decide +kernel

def extRefs_A20260042029_0 : List ExtParaRef := [⟨"§ 14, stk. 2", "A20260042029", "18", 1⟩, ⟨"§ 14, stk. 3", "A20260042029", "18", 1⟩]
def expectedExtFaults_A20260042029_0 : List ParaFault := []
theorem ext_verified_A20260042029_0 : checkExtParaRefsTo DkLaw.D.A20260042029.law extRefs_A20260042029_0 = expectedExtFaults_A20260042029_0 := by decide +kernel

def extRefs_A20260044029_0 : List ExtParaRef := [⟨"§ 17 b", "A20260044029", "15", 5⟩, ⟨"§ 17 b", "A20260044029", "15", 6⟩]
def expectedExtFaults_A20260044029_0 : List ParaFault := []
theorem ext_verified_A20260044029_0 : checkExtParaRefsTo DkLaw.D.A20260044029.law extRefs_A20260044029_0 = expectedExtFaults_A20260044029_0 := by decide +kernel

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 21 i, stk. 1", "A20260064129", "83", 0⟩, ⟨"§ 21 i, stk. 1", "A20260064129", "83 b", 0⟩, ⟨"§ 21 i, stk. 1", "A20260064129", "86", 0⟩, ⟨"§ 21 i, stk. 1", "A20260064129", "85", 0⟩, ⟨"§ 21 i, stk. 1", "A20260064129", "107", 0⟩, ⟨"§ 21 i, stk. 1", "A20260064129", "108", 0⟩, ⟨"§ 21 i, stk. 1", "A20260064129", "110", 0⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := []
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

def extRefs_A20260064229_0 : List ExtParaRef := [⟨"§ 21 i, stk. 1", "A20260064229", "90", 0⟩, ⟨"§ 21 i, stk. 1", "A20260064229", "43", 1⟩]
def expectedExtFaults_A20260064229_0 : List ParaFault := []
theorem ext_verified_A20260064229_0 : checkExtParaRefsTo DkLaw.D.A20260064229.law extRefs_A20260064229_0 = expectedExtFaults_A20260064229_0 := by decide +kernel

def extRefs_A20260097629_0 : List ExtParaRef := [⟨"§ 27, stk. 1", "A20260097629", "28", 0⟩, ⟨"§ 27, stk. 2", "A20260097629", "28", 0⟩]
def expectedExtFaults_A20260097629_0 : List ParaFault := []
theorem ext_verified_A20260097629_0 : checkExtParaRefsTo DkLaw.D.A20260097629.law extRefs_A20260097629_0 = expectedExtFaults_A20260097629_0 := by decide +kernel

end DkLaw.C.A20250104629
