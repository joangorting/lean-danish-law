import DkLaw.Basic
import DkLaw.D.A20190042629
import DkLaw.D.A20200012129
import DkLaw.D.A20210050029
import DkLaw.D.A20240046029
import DkLaw.D.A20240104029
import DkLaw.D.A20240124329
import DkLaw.D.A20250047729
import DkLaw.D.A20250129429
import DkLaw.D.A20250150029

namespace DkLaw.C.A20230118129
open DkLaw

def extRefs_A20190042629_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20190042629", "1", 2⟩]
def expectedExtFaults_A20190042629_0 : List ParaFault := []
theorem ext_verified_A20190042629_0 : checkExtParaRefsTo DkLaw.D.A20190042629.law extRefs_A20190042629_0 = expectedExtFaults_A20190042629_0 := by decide +kernel

def extRefs_A20200012129_0 : List ExtParaRef := [⟨"§ 10, stk. 4", "A20200012129", "2", 0⟩]
def expectedExtFaults_A20200012129_0 : List ParaFault := []
theorem ext_verified_A20200012129_0 : checkExtParaRefsTo DkLaw.D.A20200012129.law extRefs_A20200012129_0 = expectedExtFaults_A20200012129_0 := by decide +kernel

def extRefs_A20210050029_0 : List ExtParaRef := [⟨"§ 5, stk. 3", "A20210050029", "6", 0⟩, ⟨"§ 5, stk. 3", "A20210050029", "8 a", 0⟩, ⟨"§ 5 b, stk. 1", "A20210050029", "6", 0⟩, ⟨"§ 5 b, stk. 1", "A20210050029", "8 a", 0⟩, ⟨"§ 16 a", "A20210050029", "8 a", 0⟩]
def expectedExtFaults_A20210050029_0 : List ParaFault := []
theorem ext_verified_A20210050029_0 : checkExtParaRefsTo DkLaw.D.A20210050029.law extRefs_A20210050029_0 = expectedExtFaults_A20210050029_0 := by decide +kernel

def extRefs_A20240046029_0 : List ExtParaRef := [⟨"§ 3 a", "A20240046029", "1", 0⟩, ⟨"§ 3 a", "A20240046029", "2", 2⟩, ⟨"§ 5, stk. 1", "A20240046029", "1", 0⟩, ⟨"§ 5, stk. 2", "A20240046029", "2", 2⟩, ⟨"§ 5 b, stk. 1", "A20240046029", "1", 0⟩, ⟨"§ 5 b, stk. 1", "A20240046029", "2", 2⟩, ⟨"§ 7, stk. 1", "A20240046029", "1", 0⟩, ⟨"§ 7, stk. 1", "A20240046029", "2", 2⟩, ⟨"§ 9, stk. 1", "A20240046029", "2", 2⟩, ⟨"§ 9, stk. 1", "A20240046029", "43", 1⟩, ⟨"§ 9, stk. 1", "A20240046029", "8", 0⟩, ⟨"§ 9, stk. 2", "A20240046029", "2", 1⟩, ⟨"§ 10, stk. 1", "A20240046029", "1", 0⟩, ⟨"§ 10, stk. 1", "A20240046029", "2", 2⟩]
def expectedExtFaults_A20240046029_0 : List ParaFault := []
theorem ext_verified_A20240046029_0 : checkExtParaRefsTo DkLaw.D.A20240046029.law extRefs_A20240046029_0 = expectedExtFaults_A20240046029_0 := by decide +kernel

def extRefs_A20240104029_0 : List ExtParaRef := [⟨"§ 10, stk. 7", "A20240104029", "7", 0⟩]
def expectedExtFaults_A20240104029_0 : List ParaFault := []
theorem ext_verified_A20240104029_0 : checkExtParaRefsTo DkLaw.D.A20240104029.law extRefs_A20240104029_0 = expectedExtFaults_A20240104029_0 := by decide +kernel

def extRefs_A20240124329_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "A20240124329", "49", 1⟩]
def expectedExtFaults_A20240124329_0 : List ParaFault := []
theorem ext_verified_A20240124329_0 : checkExtParaRefsTo DkLaw.D.A20240124329.law extRefs_A20240124329_0 = expectedExtFaults_A20240124329_0 := by decide +kernel

def extRefs_A20250047729_0 : List ExtParaRef := [⟨"§ 5 b, stk. 1", "A20250047729", "21", 2⟩]
def expectedExtFaults_A20250047729_0 : List ParaFault := []
theorem ext_verified_A20250047729_0 : checkExtParaRefsTo DkLaw.D.A20250047729.law extRefs_A20250047729_0 = expectedExtFaults_A20250047729_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 12 a, stk. 2", "A20250129429", "289", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20250150029_0 : List ExtParaRef := [⟨"§ 1, stk. 4", "A20250150029", "2", 2⟩, ⟨"§ 1, stk. 4", "A20250150029", "16 h", 2⟩, ⟨"§ 4, stk. 1", "A20250150029", "9", 1⟩, ⟨"§ 4, stk. 1", "A20250150029", "9 b", 0⟩, ⟨"§ 4, stk. 1", "A20250150029", "9 d", 0⟩, ⟨"§ 4, stk. 1", "A20250150029", "13", 0⟩, ⟨"§ 4, stk. 2", "A20250150029", "9 a", 1⟩, ⟨"§ 4, stk. 2", "A20250150029", "9 a", 2⟩, ⟨"§ 4, stk. 2", "A20250150029", "9 a", 3⟩, ⟨"§ 4, stk. 2", "A20250150029", "9 a", 4⟩, ⟨"§ 4, stk. 2", "A20250150029", "9 a", 5⟩, ⟨"§ 4, stk. 2", "A20250150029", "9 a", 6⟩, ⟨"§ 4, stk. 2", "A20250150029", "9 a", 7⟩, ⟨"§ 4, stk. 2", "A20250150029", "9 a", 8⟩, ⟨"§ 4, stk. 2", "A20250150029", "9 a", 9⟩, ⟨"§ 5, stk. 1", "A20250150029", "7 u", 0⟩, ⟨"§ 5, stk. 5", "A20250150029", "9 a", 1⟩, ⟨"§ 5, stk. 5", "A20250150029", "9 a", 2⟩, ⟨"§ 5, stk. 5", "A20250150029", "9 a", 3⟩, ⟨"§ 5, stk. 5", "A20250150029", "9 a", 4⟩, ⟨"§ 5, stk. 5", "A20250150029", "9 a", 5⟩, ⟨"§ 5, stk. 5", "A20250150029", "9 a", 6⟩, ⟨"§ 5, stk. 5", "A20250150029", "9 a", 7⟩, ⟨"§ 5, stk. 5", "A20250150029", "9 a", 8⟩, ⟨"§ 5, stk. 5", "A20250150029", "9 a", 9⟩, ⟨"§ 16", "A20250150029", "9 a", 1⟩, ⟨"§ 16", "A20250150029", "9 a", 2⟩, ⟨"§ 16", "A20250150029", "9 a", 3⟩, ⟨"§ 16", "A20250150029", "9 a", 4⟩, ⟨"§ 16", "A20250150029", "9 a", 5⟩, ⟨"§ 16", "A20250150029", "9 a", 6⟩, ⟨"§ 16", "A20250150029", "9 a", 7⟩, ⟨"§ 16", "A20250150029", "9 a", 8⟩, ⟨"§ 16", "A20250150029", "9 a", 9⟩, ⟨"§ 16", "A20250150029", "9 a", 11⟩, ⟨"§ 16", "A20250150029", "3", 0⟩]
def expectedExtFaults_A20250150029_0 : List ParaFault := []
theorem ext_verified_A20250150029_0 : checkExtParaRefsTo DkLaw.D.A20250150029.law extRefs_A20250150029_0 = expectedExtFaults_A20250150029_0 := by decide +kernel

end DkLaw.C.A20230118129
